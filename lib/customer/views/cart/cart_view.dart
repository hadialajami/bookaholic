import 'package:bookaholic/core/constants/app_colors.dart';
import 'package:bookaholic/core/constants/app_strings.dart';
import 'package:bookaholic/core/constants/app_text_styles.dart';
import 'package:bookaholic/customer/controllers/cart_controller.dart';
import 'package:bookaholic/customer/controllers/profile_controller.dart';
import 'package:bookaholic/customer/data/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final CartController c = Get.find<CartController>();
  final TextEditingController _address = TextEditingController();

  @override
  void initState() {
    super.initState();
    // نعبّي العنوان من الملف الشخصي إذا موجود
    if (Get.isRegistered<AccountController>()) {
      _address.text = Get.find<AccountController>().user.value?.address ?? '';
    }
  }

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  Future<void> _pickDate(int i) async {
    final item = c.items[i];
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: item.returnDate,
      firstDate: today,
      lastDate: today.add(Duration(days: item.book.maxDays)),
    );
    if (picked != null) c.setReturnDate(i, picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Get.back(),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.arrow_back_rounded,
                          color: AppColors.burgundy),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(AppStrings.cartTitle.tr, style: AppTextStyles.h2),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                if (c.items.isEmpty) return const _EmptyCart();
                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  children: [
                    for (var i = 0; i < c.items.length; i++) ...[
                      _CartTile(
                        item: c.items[i],
                        onPlus: () => c.increase(i),
                        onMinus: () => c.decrease(i),
                        onRemove: () => c.remove(i),
                        onDate: () => _pickDate(i),
                      ),
                      const SizedBox(height: 12),
                    ],
                    const SizedBox(height: 8),

                    // العنوان
                    Text(AppStrings.cartAddress.tr,
                        style: AppTextStyles.body
                            .copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _address,
                      onChanged: (_) => c.addressError.value = null,
                      decoration: InputDecoration(
                        hintText: AppStrings.cartAddressHint.tr,
                        errorText: c.addressError.value,
                        filled: true,
                        fillColor: AppColors.card,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // طريقة الدفع (ثابتة: عند الاستلام)
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.payments_outlined,
                              color: AppColors.burgundy),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(AppStrings.cartPaymentCod.tr,
                                style: AppTextStyles.body
                                    .copyWith(fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(AppStrings.cartTotalBooks.tr,
                            style: AppTextStyles.muted),
                        Text('${c.count.value}',
                            style: AppTextStyles.title),
                      ],
                    ),
                    const SizedBox(height: 14),

                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.burgundy,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: c.sending.value
                            ? null
                            : () => c.checkout(_address.text),
                        child: c.sending.value
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2.4, color: Colors.white))
                            : Text(AppStrings.cartConfirm.tr),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartTile extends StatelessWidget {
  final CartItem item;
  final VoidCallback onPlus, onMinus, onRemove, onDate;

  const _CartTile({
    required this.item,
    required this.onPlus,
    required this.onMinus,
    required this.onRemove,
    required this.onDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.sand,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.menu_book_rounded,
                    color: AppColors.burgundy),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.book.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.body
                            .copyWith(fontWeight: FontWeight.w800)),
                    Text(item.book.author, style: AppTextStyles.muted),
                  ],
                ),
              ),
              IconButton(
                onPressed: onRemove,
                icon: const Icon(Icons.delete_outline_rounded,
                    color: AppColors.error),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              // الكمية
              IconButton(
                  onPressed: onMinus,
                  icon: const Icon(Icons.remove_circle_outline_rounded,
                      color: AppColors.burgundy)),
              Text('${item.quantity}', style: AppTextStyles.title),
              IconButton(
                  onPressed: onPlus,
                  icon: const Icon(Icons.add_circle_outline_rounded,
                      color: AppColors.burgundy)),
              const Spacer(),
              // تاريخ الإرجاع
              OutlinedButton.icon(
                onPressed: onDate,
                icon: const Icon(Icons.event_rounded, size: 18),
                label: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(item.returnDateText),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.burgundy,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.shopping_bag_outlined,
                size: 56, color: AppColors.burgundy),
            const SizedBox(height: 14),
            Text(AppStrings.cartEmpty.tr,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text(AppStrings.cartEmptyHint.tr,
                textAlign: TextAlign.center, style: AppTextStyles.muted),
          ],
        ),
      ),
    );
  }
}