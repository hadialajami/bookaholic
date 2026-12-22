import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../../controllers/customers_controller.dart';
import '../../models/borrower_model.dart';
import '../widgets/admin_card.dart';
import 'customer_history_dialog.dart';

class CustomersView extends GetView<AdminCustomersController> {
  const CustomersView({super.key});

  // المستعير، الهاتف، إجمالي الطلبات، طلبات حالية، كتب مُرجعة
  static const _flex = [4, 3, 2, 2, 2];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) return const LoadingView();

      final list = controller.borrowers.toList();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppStrings.borrowersCount.trParams({'n': '${list.length}'}),
            style: AppTextStyles.muted,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: list.isEmpty
                ? EmptyState(
                    icon: Icons.people_outline_rounded,
                    title: AppStrings.noBorrowers.tr,
                  )
                : SingleChildScrollView(
                    child: AdminCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      child: Column(
                        children: [
                          _header(),
                          for (final b in list) _borrowerRow(b),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      );
    });
  }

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
        _head(AppStrings.colBorrower.tr),
        _head(AppStrings.colPhone.tr),
        _head(AppStrings.colTotalOrders.tr),
        _head(AppStrings.colCurrentOrders.tr),
        _head(AppStrings.colReturnedBooks.tr),
      ]);

  Widget _borrowerRow(BorrowerModel b) => InkWell(
        onTap: () => Get.dialog(CustomerHistoryDialog(borrower: b)),
        child: _row([
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.burgundy,
                foregroundColor: AppColors.cream,
                child: Text(b.initial),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(b.name,
                    style: AppTextStyles.body
                        .copyWith(fontWeight: FontWeight.w800)),
              ),
            ],
          ),
          Text(b.phone,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.start,
              style: AppTextStyles.body),
          Text('${b.totalOrders}',
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
          Text('${b.currentOrders}',
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
          Text('${b.returnedBooks}',
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
        ]),
      );
}