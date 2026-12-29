import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/order_model.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/status_chip.dart';
import '../../controllers/requests_controller.dart';
import '../widgets/admin_card.dart';

/// القائمة الجانبية لتفاصيل الطلب: بتقرأ الطلب المختار من الكنترولر،
/// فلما تتغير الحالة أو الدفع بتتحدث لحالها
class RequestDrawer extends GetView<AdminRequestsController> {
  const RequestDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final o = controller.selected;
      if (o == null) return const SizedBox.shrink();

      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _header(o),
          const SizedBox(height: 16),
          _borrowerCard(o),
          const SizedBox(height: 16),
          _booksCard(o),
          const SizedBox(height: 16),
          _paymentCard(o),
          const SizedBox(height: 16),
          _statusCard(o),
        ],
      );
    });
  }

  Widget _header(OrderModel o) => Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.requestTitle.trParams({'id': '${o.id}'}),
                    style: AppTextStyles.h2),
                Text(
                  AppStrings.createdOn
                      .trParams({'date': DateHelper.format(o.createdAt)}),
                  style: AppTextStyles.muted,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      );

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(text, style: AppTextStyles.title),
      );

  Widget _kv(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                width: 110, child: Text(label, style: AppTextStyles.muted)),
            Expanded(
              child: Text(value,
                  style: AppTextStyles.body
                      .copyWith(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      );

  // ===== معلومات المستعير =====
  Widget _borrowerCard(OrderModel o) => AdminCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _title(AppStrings.borrowerInfo.tr),
            _kv(AppStrings.borrowerName.tr, o.userName ?? '-'),
            _kv(AppStrings.colPhone.tr, o.userPhone ?? '-'),
            _kv(AppStrings.deliveryAddress.tr,
                o.address.isEmpty ? '-' : o.address),
          ],
        ),
      );

  // ===== الكتب ومواعيد الإرجاع =====
  Widget _booksCard(OrderModel o) => AdminCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _title(AppStrings.booksAndReturn.tr),
            for (final item in o.items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.sand,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.menu_book_rounded,
                          color: AppColors.burgundy),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.bookTitle,
                              style: AppTextStyles.body
                                  .copyWith(fontWeight: FontWeight.w800)),
                          Text(
                            AppStrings.qtyReturn.trParams({
                              'q': '${item.quantity}',
                              'date': DateHelper.format(item.dateReturn),
                            }),
                            style: AppTextStyles.muted,
                          ),
                        ],
                      ),
                    ),
                    Text(
                        '\$${(item.price * item.quantity).toStringAsFixed(2)}',
                        style: AppTextStyles.body
                            .copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            const Divider(color: AppColors.border, height: 24),
            Row(
              children: [
                Expanded(
                  child: Text(AppStrings.totalAmount.tr,
                      style: AppTextStyles.title),
                ),
                Text('\$${o.total.toStringAsFixed(2)}',
                    style: AppTextStyles.h2.copyWith(fontSize: 22)),
              ],
            ),
          ],
        ),
      );

  // ===== الدفع =====
  Widget _paymentCard(OrderModel o) {
    final unpaid = o.paymentStatus == PaymentStatus.unpaid;

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                  child: Text(AppStrings.paymentTitle.tr,
                      style: AppTextStyles.title)),
              StatusChip.payment(o.paymentStatus),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.paymentMethod.trParams(
                {'m': o.paymentInfo.isEmpty ? '-' : o.paymentInfo}),
            style: AppTextStyles.muted,
          ),
          if (unpaid) ...[
            const SizedBox(height: 12),
            Obx(() => AppButton(
                  label: AppStrings.confirmPayment.tr,
                  outlined: true,
                  loading: controller.isSaving.value,
                  onPressed: () => controller.markPaid(o),
                )),
          ],
        ],
      ),
    );
  }

  // ===== تغيير حالة الطلب (للأمام بخطوة وحدة) =====
  Widget _statusCard(OrderModel o) => AdminCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _title(AppStrings.changeStatusTitle.tr),
            for (final s in OrderStatus.values) _statusOption(o, s),
          ],
        ),
      );

  Widget _statusOption(OrderModel o, OrderStatus s) {
    final isCurrent = s == o.status;
    final isNext = s.index == o.status.index + 1;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Opacity(
        // الحالات اللي فاتت أو اللي بعيدة بتبين معطّلة
        opacity: (isCurrent || isNext) ? 1 : 0.45,
        child: Material(
          color: isCurrent ? AppColors.sand : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: isNext ? () => controller.changeStatus(o, s) : null,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isNext ? AppColors.burgundy : AppColors.border,
                  width: isNext ? 1.5 : 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isCurrent
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: AppColors.burgundy,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(s.label,
                        style: AppTextStyles.body
                            .copyWith(fontWeight: FontWeight.w700)),
                  ),
                  if (isCurrent)
                    Text(AppStrings.currentStatus.tr,
                        style: AppTextStyles.muted.copyWith(fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}