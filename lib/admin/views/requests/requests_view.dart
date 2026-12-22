import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/order_model.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../../../core/widgets/status_chip.dart';
import '../../controllers/requests_controller.dart';
import '../widgets/admin_card.dart';
import 'request_drawer.dart';

class RequestsView extends GetView<AdminRequestsController> {
  const RequestsView({super.key});

  // الطلب، المستعير، الكتب، تاريخ الطلب، أقرب إرجاع، المبلغ، الحالة، الدفع
  static const _flex = [2, 3, 5, 3, 3, 2, 3, 3];

  // (مفتاح الفلتر، مفتاح النص)
  static const _filters = [
    ('all', AppStrings.filterAllOrders),
    ('preparing', AppStrings.preparing),
    ('sent', AppStrings.sent),
    ('delivered', AppStrings.delivered),
    ('unpaid', AppStrings.unpaid),
    ('paid', AppStrings.paid),
  ];

  /// القائمة الجانبية: بتنزلق من جهة النهاية (يسار بالعربي)
  void _openDrawer(OrderModel o) {
    controller.select(o);
    Get.generalDialog(
      barrierDismissible: true,
      barrierLabel: 'close',
      barrierColor: Colors.black45,
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (_, _, _) => Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Material(
          color: AppColors.bg,
          child: const SizedBox(
            width: 440,
            height: double.infinity,
            child: RequestDrawer(),
          ),
        ),
      ),
      transitionBuilder: (context, anim, _, child) {
        final rtl = Directionality.of(context) == TextDirection.rtl;
        return SlideTransition(
          position: Tween<Offset>(
            begin: Offset(rtl ? -1.0 : 1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) return const LoadingView();

      final list = controller.visible;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(AppStrings.requestsSubtitle.tr, style: AppTextStyles.muted),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in _filters)
                _chip(f.$2.tr, controller.filter.value == f.$1,
                    () => controller.filter.value = f.$1),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: list.isEmpty
                ? EmptyState(
                    icon: Icons.receipt_long_outlined,
                    title: AppStrings.noRequests.tr,
                  )
                : SingleChildScrollView(
                    child: AdminCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      child: Column(
                        children: [
                          _header(),
                          for (final o in list) _orderRow(o),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      );
    });
  }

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

  Widget _row(List<Widget> cells) => Container(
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

  Widget _head(String text) => Text(text,
      style: AppTextStyles.muted.copyWith(fontWeight: FontWeight.w700));

  Widget _header() => _row([
        _head(AppStrings.colOrder.tr),
        _head(AppStrings.colBorrower.tr),
        _head(AppStrings.colBooks.tr),
        _head(AppStrings.colRequestDate.tr),
        _head(AppStrings.colNearestReturn.tr),
        _head(AppStrings.colAmount.tr),
        _head(AppStrings.colOrderStatus.tr),
        _head(AppStrings.colPayment.tr),
      ]);

  Widget _orderRow(OrderModel o) {
    final nearest = o.nearestReturn;
    return InkWell(
      onTap: () => _openDrawer(o),
      child: _row([
        Text('#${o.id}',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
        Text(o.userName ?? '', style: AppTextStyles.body),
        Text(o.items.map((e) => e.bookTitle).join('، '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.body),
        Text(DateHelper.format(o.createdAt), style: AppTextStyles.body),
        Text(nearest == null ? '-' : DateHelper.format(nearest),
            style: AppTextStyles.body),
        Text('\$${o.total.toStringAsFixed(2)}',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusChip.order(o.status),
        ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusChip.payment(o.paymentStatus),
        ),
      ]),
    );
  }
}