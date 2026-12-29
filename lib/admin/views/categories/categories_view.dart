import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/category_model.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../../controllers/admin_categories_controller.dart';
import '../widgets/admin_card.dart';
import 'category_dialog.dart';

class CategoriesView extends GetView<AdminCategoriesController> {
  const CategoriesView({super.key});

  void _openForm([CategoryModel? cat]) {
    controller.prepareForm(cat);
    Get.dialog(const CategoryDialog());
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) return const LoadingView();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.categoriesCount.trParams({
                    'n': '${controller.items.length}',
                  }),
                  style: AppTextStyles.muted,
                ),
              ),
              SizedBox(
                width: 200,
                child: AppButton(
                  label: AppStrings.addCategory.tr,
                  icon: Icons.add,
                  onPressed: () => _openForm(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: controller.items.isEmpty
                ? EmptyState(
                    icon: Icons.sell_outlined,
                    title: AppStrings.noCategories.tr,
                  )
                : GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 380,
                          mainAxisExtent: 104,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount: controller.items.length,
                    itemBuilder: (_, i) => _card(controller.items[i]),
                  ),
          ),
        ],
      );
    });
  }

  Widget _card(CategoryModel c) {
    final count = c.booksCount ?? 0;

    return AdminCard(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.burgundy,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.sell_outlined, color: AppColors.cream),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.title,
                ),
                Text(
                  count == 0
                      ? AppStrings.noBooks.tr
                      : AppStrings.booksCount.trParams({'n': '$count'}),
                  style: AppTextStyles.muted,
                ),
              ],
            ),
          ),
          _iconBtn(
            Icons.edit_outlined,
            AppColors.sand,
            AppColors.burgundy,
            () => _openForm(c),
          ),
          const SizedBox(width: 8),
          _iconBtn(
            Icons.delete_outline,
            AppColors.error.withOpacity(0.15),
            AppColors.error,
            () => controller.delete(c),
          ),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon, Color bg, Color fg, VoidCallback onTap) =>
      Material(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Icon(icon, size: 20, color: fg),
          ),
        ),
      );
}
