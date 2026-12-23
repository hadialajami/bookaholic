import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../controllers/reports_controller.dart';
import '../../models/report_model.dart';
import '../widgets/admin_card.dart';
import '../widgets/bar_chart.dart';

class ReportsView extends GetView<AdminReportsController> {
  const ReportsView({super.key});

  // (عدد الأيام، مفتاح النص)
  static const _periods = [
    (30, AppStrings.last30),
    (90, AppStrings.last3m),
    (180, AppStrings.last6m),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final days = controller.days.value;

      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 20,
          children: [
            Text(AppStrings.reportsSubtitle.tr, style: AppTextStyles.muted),
            _toolbar(days),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24,
              children: [
                Expanded(
                  child: _chartCard(AppStrings.borrowedBooksChart.tr,
                      controller.borrowed.toList(), AppColors.burgundy),
                ),
                Expanded(
                  child: _chartCard(AppStrings.ordersChart.tr,
                      controller.ordersCount.toList(),
                      const Color(0xFF8B5A4B)),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24,
              children: [
                Expanded(
                  child: AdminCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(AppStrings.topBooks.tr,
                            style: AppTextStyles.title),
                        const SizedBox(height: 16),
                        BarList(
                          items: controller.topBooks.toList(),
                          color: AppColors.burgundy,
                          valueText: (v) =>
                              AppStrings.borrowsCount.trParams({'n': '$v'}),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: AdminCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(AppStrings.ordersByStatus.tr,
                            style: AppTextStyles.title),
                        const SizedBox(height: 16),
                        BarList(
                          items: controller.byStatus,
                          color: const Color(0xFF8B5A4B),
                          valueText: (v) => '$v',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _toolbar(int days) => Row(
        children: [
          Text(AppStrings.periodLabel.tr,
              style:
                  AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(width: 12),
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final p in _periods)
                  _chip(p.$2.tr, days == p.$1,
                      () => controller.setPeriod(p.$1)),
              ],
            ),
          ),
          SizedBox(
            width: 170,
            child: AppButton(
              label: AppStrings.exportPdf.tr,
              icon: Icons.download_rounded,
              outlined: true,
              onPressed: controller.exportPdf,
            ),
          ),
        ],
      );

  Widget _chip(String label, bool active, VoidCallback onTap) => Material(
        color: active ? AppColors.burgundy : AppColors.sand,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              label,
              style: AppTextStyles.body.copyWith(
                color: active ? AppColors.cream : AppColors.burgundy,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      );

  Widget _chartCard(String title, List<ReportPoint> points, Color color) =>
      AdminCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: AppTextStyles.title),
            Text(AppStrings.sampleData.tr,
                style: AppTextStyles.muted.copyWith(fontSize: 12)),
            const SizedBox(height: 16),
            SimpleBarChart(points: points, color: color),
          ],
        ),
      );
}