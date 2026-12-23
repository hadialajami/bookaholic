import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../models/report_model.dart';

/// أعمدة عمودية (بدون حزمة خارجية)
class SimpleBarChart extends StatelessWidget {
  final List<ReportPoint> points;
  final Color color;
  final double height;

  const SimpleBarChart({
    super.key,
    required this.points,
    required this.color,
    this.height = 220,
  });

  @override
  Widget build(BuildContext context) {
    final maxV =
        points.fold<int>(1, (m, p) => p.value > m ? p.value : m);
    // مكان الأرقام والأسماء حوالين العمود
    final barMax = height - 56;

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (final p in points)
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('${p.value}',
                    style: AppTextStyles.body
                        .copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Container(
                  width: 52,
                  height: (barMax * p.value / maxV).clamp(4.0, barMax),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(10)),
                  ),
                ),
                const SizedBox(height: 6),
                Text(p.label,
                    style: AppTextStyles.muted.copyWith(fontSize: 12)),
              ],
            ),
        ],
      ),
    );
  }
}

/// قائمة أشرطة أفقية: الاسم والرقم فوق، والشريط تحت
class BarList extends StatelessWidget {
  final List<ReportPoint> items;
  final Color color;
  final String Function(int value) valueText;

  const BarList({
    super.key,
    required this.items,
    required this.color,
    required this.valueText,
  });

  @override
  Widget build(BuildContext context) {
    final maxV = items.fold<int>(1, (m, p) => p.value > m ? p.value : m);

    return Column(
      children: [
        for (final p in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(p.label,
                          style: AppTextStyles.body
                              .copyWith(fontWeight: FontWeight.w700)),
                    ),
                    Text(valueText(p.value), style: AppTextStyles.muted),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: p.value / maxV,
                    minHeight: 8,
                    backgroundColor: AppColors.sand,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}