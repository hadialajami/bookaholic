import 'package:bookaholic/core/utils/snackbar_helper.dart';
import 'package:bookaholic/core/widgets/book_card.dart';
import 'package:bookaholic/core/widgets/loading_overlay.dart';
import 'package:bookaholic/core/widgets/square_button.dart';
import 'package:bookaholic/customer/controllers/book_details_controller.dart';
import 'package:bookaholic/customer/controllers/category_book_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/category_model.dart';
import '../../../core/utils/count_text.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../controllers/cart_controller.dart';


class CategoryBooksView extends StatefulWidget {
  const CategoryBooksView({super.key});

  @override
  State<CategoryBooksView> createState() => _CategoryBooksViewState();
}

class _CategoryBooksViewState extends State<CategoryBooksView> {
  late final CategoryModel category;
  late final CategoryBooksController c;
  final CartController cart = Get.find<CartController>();
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    category = Get.arguments as CategoryModel;
    // tag: حتى لا يتعارض لو فُتح أكثر من تصنيف بنفس الوقت
    c = Get.put(CategoryBooksController(category), tag: 'cat_${category.id}');
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.burgundy : AppColors.sand,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: AppTextStyles.body.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: selected ? AppColors.cream : AppColors.muted)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sortLabels = {
      CategorySort.newest: AppStrings.sortNewest.tr,
      CategorySort.name: AppStrings.sortName.tr,
      CategorySort.price: AppStrings.sortPrice.tr,
    };

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Column(
            children: [
              // الهيدر
              Row(
                children: [
                  SquareButton(
                      icon: Icons.arrow_back_rounded, onTap: () => Get.back()),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(category.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.h2),
                        Obx(() => Text(booksCountText(c.total),
                            style: AppTextStyles.muted)),
                      ],
                    ),
                  ),
                  Obx(() => SquareButton(
                        icon: Icons.shopping_bag_outlined,
                        badge: cart.count.value,
                        onTap: () => AppSnack,
                      )),
                ],
              ),
              const SizedBox(height: 14),

              // بحث محلي ضمن التصنيف
              TextField(
                controller: _search,
                onChanged: (v) => c.query.value = v,
                style: AppTextStyles.body,
                decoration: InputDecoration(
                  hintText: AppStrings.searchInCategory
                      .trParams({'name': category.name}),
                  hintStyle: AppTextStyles.muted,
                  prefixIcon:
                      const Icon(Icons.search_rounded, color: AppColors.muted),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: AppColors.burgundy),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // الترتيب
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Obx(() => Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(AppStrings.sortBy.tr, style: AppTextStyles.muted),
                        for (final s in CategorySort.values)
                          _chip(sortLabels[s]!, c.sort.value == s,
                              () => c.sort.value = s),
                      ],
                    )),
              ),
              const SizedBox(height: 14),

              // المحتوى
              Expanded(
                child: Obx(() {
                  if (c.loading.value) return const LoadingView();
                  if (c.errorMsg.value != null) {
                    return ErrorView(message: c.errorMsg.value!, onRetry: c.load);
                  }
                  if (c.total == 0) {
                    return EmptyState(
                      icon: Icons.menu_book_outlined,
                      title: AppStrings.emptyCategoryTitle.tr,
                      subtitle: AppStrings.emptyCategorySub.tr,
                      actionLabel: AppStrings.browseOther.tr,
                      onAction: () => Get.back(),
                    );
                  }
                  final list = c.visible;
                  if (list.isEmpty) {
                    return EmptyState(
                      icon: Icons.search_rounded,
                      title: AppStrings.noResultsTitle.tr,
                      subtitle: AppStrings.noResultsSub.tr,
                      actionLabel: AppStrings.clearSearch.tr,
                      onAction: () {
                        _search.clear();
                        c.query.value = '';
                      },
                    );
                  }
                  return RefreshIndicator(
                    color: AppColors.burgundy,
                    onRefresh: c.load,
                    child: GridView.builder(
                      padding: const EdgeInsets.only(bottom: 24),
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 190,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.58,
                      ),
                      itemCount: list.length,
                      itemBuilder: (_, i) => BookCard(book: list[i]),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}