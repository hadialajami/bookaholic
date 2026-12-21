import 'package:bookaholic/core/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/book_model.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/book_cover.dart';
import '../../controllers/book_details_controller.dart';
import '../../controllers/favorites_controller.dart';


class BookDetailsView extends StatefulWidget {
  const BookDetailsView({super.key});

  @override
  State<BookDetailsView> createState() => _BookDetailsViewState();
}

class _BookDetailsViewState extends State<BookDetailsView> {
  late final BookDetailsController c;
  final FavoritesController fav = Get.find<FavoritesController>();

  @override
  void initState() {
    super.initState();
    final book = Get.arguments as BookModel;
    c = Get.put(BookDetailsController(book), tag: 'book_${book.id}');
  }

  Widget _chip(String text, Color bg, Color fg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
        child: Text(text,
            style: AppTextStyles.muted
                .copyWith(color: fg, fontSize: 12, fontWeight: FontWeight.w700)),
      );

  Widget _stat(String label, String value) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Text(label,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.muted.copyWith(fontSize: 11)),
              const SizedBox(height: 6),
              Text(value, style: AppTextStyles.title),
            ],
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Obx(() {
          final b = c.book.value;
          return Column(
            children: [
              // الهيدر
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Row(
                  children: [
                    SquareButton(
                        icon: Icons.arrow_back_rounded,
                        onTap: () => Get.back()),
                    Expanded(
                      child: Text(AppStrings.bookDetails.tr,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.title),
                    ),
                    SquareButton(
                      icon: fav.isFav(b.id)
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      onTap: () => fav.toggle(b.id),
                    ),
                  ],
                ),
              ),

              // المحتوى
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                  children: [
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.22),
                                blurRadius: 24,
                                offset: const Offset(0, 12)),
                          ],
                        ),
                        child: BookCover(book: b, width: 170, height: 240),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(b.title, style: AppTextStyles.h2.copyWith(fontSize: 26)),
                    const SizedBox(height: 4),
                    Text(b.author,
                        style: AppTextStyles.body
                            .copyWith(color: AppColors.burgundy)),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _chip(b.categoryName, AppColors.sand, AppColors.muted),
                        b.isAvailable
                            ? _chip(AppStrings.availableForBorrow.tr,
                                AppColors.paidBg, AppColors.green)
                            : _chip(AppStrings.unavailableNow.tr,
                                AppColors.unpaidBg, AppColors.error),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        _stat(AppStrings.copiesAvailable.tr, '${b.quantity}'),
                        const SizedBox(width: 10),
                        _stat(AppStrings.borrowPrice.tr, b.priceText),
                        const SizedBox(width: 10),
                        _stat(AppStrings.maxPeriod.tr,
                            AppStrings.daysN.trParams({'n': '${b.maxDays}'})),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Text(AppStrings.aboutBook.tr, style: AppTextStyles.title),
                    const SizedBox(height: 8),
                    Text(b.description,
                        style: AppTextStyles.body.copyWith(height: 1.8)),
                  ],
                ),
              ),

              // الشريط السفلي: السعر + الزر
              Container(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(28)),
                  border: Border.all(color: AppColors.border),
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(AppStrings.borrowPrice.tr,
                              style: AppTextStyles.muted.copyWith(fontSize: 12)),
                          Text(b.priceText,
                              style: AppTextStyles.h2.copyWith(fontSize: 24)),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: b.isAvailable
                            ? AppButton(
                                label: AppStrings.addToCart.tr,
                                icon: Icons.add_shopping_cart_rounded,
                                onPressed: c.addToCart,
                              )
                            : AppButton(
                                label: AppStrings.notifyMe.tr,
                                icon: Icons.notifications_none_rounded,
                                outlined: true,
                                onPressed: c.notifyMe,
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}