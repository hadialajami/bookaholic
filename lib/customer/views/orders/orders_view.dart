import 'package:bookaholic/core/constants/app_colors.dart';
import 'package:bookaholic/core/constants/app_enums.dart';
import 'package:bookaholic/core/constants/app_strings.dart';
import 'package:bookaholic/core/constants/app_text_styles.dart';
import 'package:bookaholic/core/models/order_model.dart';
import 'package:bookaholic/core/utils/date_utils.dart';
import 'package:bookaholic/core/widgets/status_chip.dart';
import 'package:bookaholic/customer/controllers/orders_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<OrdersController>();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(AppStrings.ordersTitle.tr, style: AppTextStyles.h2),
          ),
          Expanded(
            child: Obx(() {
              if (c.loading.value) {
                return const Center(
                    child: CircularProgressIndicator(color: AppColors.burgundy));
              }
              if (c.error.value != null) {
                return _Message(
                  icon: Icons.wifi_off_rounded,
                  text: c.error.value!,
                  actionLabel: AppStrings.retry.tr,
                  onAction: c.load,
                );
              }
              if (c.orders.isEmpty) {
                return _Message(
                  icon: Icons.receipt_long_outlined,
                  text: AppStrings.ordersEmpty.tr,
                  hint: AppStrings.ordersEmptyHint.tr,
                );
              }
              return RefreshIndicator(
                color: AppColors.burgundy,
                onRefresh: () => c.load(silent: true),
                child: ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  itemCount: c.orders.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => _OrderCard(order: c.orders[i]),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ───────── بطاقة الطلب بالقائمة ─────────
class _OrderCard extends StatelessWidget {
  final OrderModel order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _openDetails(order),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                        AppStrings.requestTitle
                            .trParams({'id': '${order.id}'}),
                        style: AppTextStyles.title),
                  ),
                  StatusChip.order(order.status),
                ],
              ),
              const SizedBox(height: 4),
              Text(DateHelper.format(order.createdAt),
                  style: AppTextStyles.muted),
              const SizedBox(height: 10),
              Text(order.items.map((e) => e.bookTitle).join('، '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.body),
              const SizedBox(height: 10),
              Row(
                children: [
                  StatusChip.payment(order.paymentStatus),
                  const Spacer(),
                  Text('\$${order.total.toStringAsFixed(2)}',
                      style: AppTextStyles.body
                          .copyWith(fontWeight: FontWeight.w800)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


void _openDetails(OrderModel o) {
  Get.bottomSheet(
    _OrderDetails(order: o),
    isScrollControlled: true,
    backgroundColor: AppColors.bg,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
  );
}

class _OrderDetails extends StatelessWidget {
  final OrderModel order;
  const _OrderDetails({required this.order});

  Widget _card(String title, Widget child) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.title),
            const SizedBox(height: 10),
            child,
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final o = order;
    final maxH = MediaQuery.of(context).size.height * 0.85;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxH),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          AppStrings.requestTitle.trParams({'id': '${o.id}'}),
                          style: AppTextStyles.h2),
                      Text(
                        AppStrings.createdOn.trParams(
                            {'date': DateHelper.format(o.createdAt)}),
                        style: AppTextStyles.muted,
                      ),
                    ],
                  ),
                ),
                IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close_rounded)),
              ],
            ),
            const SizedBox(height: 16),

            // شريط تتبع الحالة
            _card(AppStrings.ordersTrack.tr, _Tracker(status: o.status)),
            const SizedBox(height: 12),

            // الكتب
            _card(
              AppStrings.booksAndReturn.tr,
              Column(
                children: [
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
                                    style: AppTextStyles.body.copyWith(
                                        fontWeight: FontWeight.w800)),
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
                              '\$${item.subtotal.toStringAsFixed(2)}',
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
                              style: AppTextStyles.title)),
                      Text('\$${o.total.toStringAsFixed(2)}',
                          style: AppTextStyles.h2.copyWith(fontSize: 22)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // العنوان والدفع
            _card(
              AppStrings.paymentTitle.tr,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text(AppStrings.paymentTitle.tr,
                        style: AppTextStyles.muted),
                    const Spacer(),
                    StatusChip.payment(o.paymentStatus),
                  ]),
                  const SizedBox(height: 8),
                  Text(
                    AppStrings.paymentMethod.trParams(
                        {'m': o.paymentInfo.isEmpty ? '-' : o.paymentInfo}),
                    style: AppTextStyles.muted,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${AppStrings.deliveryAddress.tr}: ${o.address.isEmpty ? '-' : o.address}',
                    style: AppTextStyles.muted,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────── شريط تتبع الحالة: تحضير ← إرسال ← استلام ─────────
class _Tracker extends StatelessWidget {
  final OrderStatus status;
  const _Tracker({required this.status});

  @override
  Widget build(BuildContext context) {
    final steps = OrderStatus.values;

    return Row(
      children: [
        for (var i = 0; i < steps.length; i++) ...[
          Expanded(
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i <= status.index
                        ? AppColors.burgundy
                        : AppColors.sand,
                  ),
                  child: Icon(
                    i <= status.index
                        ? Icons.check_rounded
                        : Icons.circle_outlined,
                    size: 18,
                    color: i <= status.index
                        ? AppColors.cream
                        : AppColors.border,
                  ),
                ),
                const SizedBox(height: 6),
                Text(steps[i].label,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.muted.copyWith(
                      fontSize: 12,
                      fontWeight: i == status.index
                          ? FontWeight.w800
                          : FontWeight.w500,
                    )),
              ],
            ),
          ),
          if (i != steps.length - 1)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 22),
                child: Container(
                  height: 3,
                  color: i < status.index
                      ? AppColors.burgundy
                      : AppColors.sand,
                ),
              ),
            ),
        ],
      ],
    );
  }
}

class _Message extends StatelessWidget {
  final IconData icon;
  final String text;
  final String? hint;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _Message({
    required this.icon,
    required this.text,
    this.hint,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: AppColors.burgundy),
            const SizedBox(height: 14),
            Text(text,
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
            if (hint != null) ...[
              const SizedBox(height: 6),
              Text(hint!, textAlign: TextAlign.center, style: AppTextStyles.muted),
            ],
            if (onAction != null) ...[
              const SizedBox(height: 14),
              TextButton(onPressed: onAction, child: Text(actionLabel ?? '')),
            ],
          ],
        ),
      ),
    );
  }
}