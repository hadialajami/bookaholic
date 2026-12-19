import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/order_model.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../../../core/widgets/status_chip.dart';
import '../../controllers/admin_shell_controller.dart';
import '../../controllers/dashboard_controller.dart';
import '../widgets/admin_card.dart';
import '../widgets/stat_card.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  // عرض أعمدة الجدول: الطلب، المستعير، الكتب، التاريخ، الحالة
  static const _flex = [2, 3, 5, 3, 3];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) return const LoadingView();

      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 24,
          children: [
            _stats(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24,
              children: [
                Expanded(flex: 6, child: _latestOrders()),
                Expanded(
                  flex: 4,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 24,
                    children: [_notifications(), _byCategory()],
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _stats() => Row(
        spacing: 16,
        children: [
          Expanded(
            child: StatCard(
                title: AppStrings.statTotalBooks.tr,
                value: controller.totalBooks,
                icon: Icons.menu_book_outlined),
          ),
          Expanded(
            child: StatCard(
                title: AppStrings.statAvailableCopies.tr,
                value: controller.availableCopies,
                icon: Icons.inventory_2_outlined),
          ),
          Expanded(
            child: StatCard(
                title: AppStrings.statNewOrders.tr,
                value: controller.newOrders,
                icon: Icons.receipt_long_outlined),
          ),
          Expanded(
            child: StatCard(
                title: AppStrings.statBorrowedNow.tr,
                value: controller.borrowedNow,
                icon: Icons.local_shipping_outlined),
          ),
        ],
      );

  // ===== جدول أحدث الطلبات =====
  Widget _latestOrders() => AdminCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(AppStrings.latestRequests.tr,
                      style: AppTextStyles.title),
                ),
                TextButton(
                  // 3 = صفحة طلبات الاستعارة بالشريط الجانبي
                  onPressed: () => Get.find<AdminShellController>().go(3),
                  child: Text(AppStrings.viewAll.tr,
                      style: AppTextStyles.body.copyWith(
                          color: AppColors.burgundy,
                          fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _tableRow([
              _head(AppStrings.colOrder.tr),
              _head(AppStrings.colBorrower.tr),
              _head(AppStrings.colBooks.tr),
              _head(AppStrings.colDate.tr),
              _head(AppStrings.colStatus.tr),
            ]),
            for (final o in controller.recentOrders) _orderRow(o),
          ],
        ),
      );

  Widget _head(String text) => Text(text,
      style: AppTextStyles.muted.copyWith(fontWeight: FontWeight.w700));

  Widget _tableRow(List<Widget> cells) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border)),
        ),
        child: Row(
          children: [
            for (var i = 0; i < cells.length; i++)
              Expanded(flex: _flex[i], child: cells[i]),
          ],
        ),
      );

  Widget _orderRow(OrderModel o) => _tableRow([
        Text('#${o.id}',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
        Text(o.userName ?? '', style: AppTextStyles.body),
        Text(o.items.map((e) => e.bookTitle).join('، '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.body),
        Text(DateHelper.format(o.createdAt), style: AppTextStyles.body),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusChip.order(o.status),
        ),
      ]);

  // ===== آخر الإشعارات (من الطلبات الجديدة) =====
  Widget _notifications() {
    final fresh = controller.orders
        .where((o) => o.status == OrderStatus.preparing)
        .take(3)
        .toList();

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(AppStrings.latestNotifications.tr, style: AppTextStyles.title),
          const SizedBox(height: 8),
          for (final o in fresh) _notifRow(o),
        ],
      ),
    );
  }

  Widget _notifRow(OrderModel o) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.burgundy,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.receipt_long_outlined,
                  color: AppColors.cream, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.notifNewOrder.trParams({'id': '${o.id}'}),
                      style: AppTextStyles.body
                          .copyWith(fontWeight: FontWeight.w700)),
                  Text(
                    AppStrings.notifFrom.trParams({
                      'name': o.userName ?? '',
                      'n': '${o.items.length}',
                    }),
                    style: AppTextStyles.muted,
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  // ===== الكتب حسب التصنيف =====
  Widget _byCategory() {
    final cats = controller.categories;
    // أكبر عدد، لنحسب طول كل شريط نسبةً له
    final maxCount = cats.fold<int>(
        1, (m, c) => (c.booksCount ?? 0) > m ? (c.booksCount ?? 0) : m);

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(AppStrings.booksByCategory.tr, style: AppTextStyles.title),
          const SizedBox(height: 16),
          for (final c in cats)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(c.name,
                            style: AppTextStyles.body
                                .copyWith(fontWeight: FontWeight.w700)),
                      ),
                      Text(
                        AppStrings.booksCount
                            .trParams({'n': '${c.booksCount ?? 0}'}),
                        style: AppTextStyles.muted,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: (c.booksCount ?? 0) / maxCount,
                      minHeight: 8,
                      backgroundColor: AppColors.sand,
                      color: AppColors.burgundy,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}