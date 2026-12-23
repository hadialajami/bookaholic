import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/status_chip.dart';
import '../../models/borrower_model.dart';

/// سجل طلبات مستعير (الأرشيف)
class CustomerHistoryDialog extends StatelessWidget {
  final BorrowerModel borrower;

  const CustomerHistoryDialog({super.key, required this.borrower});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.card,
      insetPadding: const EdgeInsets.all(24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        side: const BorderSide(color: AppColors.border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 560),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.burgundy,
                    foregroundColor: AppColors.cream,
                    child: Text(borrower.initial),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(borrower.name, style: AppTextStyles.h2),
                        Text(borrower.phone,
                            textDirection: TextDirection.ltr,
                            style: AppTextStyles.muted),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(AppStrings.orderHistory.tr, style: AppTextStyles.title),
              const SizedBox(height: 8),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final o in borrower.orders)
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: const BoxDecoration(
                          border: Border(
                              top: BorderSide(color: AppColors.border)),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 64,
                              child: Text('#${o.id}',
                                  style: AppTextStyles.body
                                      .copyWith(fontWeight: FontWeight.w800)),
                            ),
                            Expanded(
                              child: Text(
                                o.items.map((e) => e.bookTitle).join('، '),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.body,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(DateHelper.format(o.createdAt),
                                style: AppTextStyles.muted),
                            const SizedBox(width: 12),
                            StatusChip.order(o.status),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}