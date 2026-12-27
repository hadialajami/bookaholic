import 'package:bookaholic/core/widgets/loading_overlay.dart';
import 'package:bookaholic/customer/controllers/category_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/category_icons.dart';
import '../../../core/utils/count_text.dart';
import '../../../core/widgets/error_view.dart';



/// محتوى تبويب التصنيفات (بدون Scaffold)
class CategoriesView extends StatefulWidget {
  const CategoriesView({super.key});

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  final CategoriesController c = Get.put(CategoriesController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.categories.tr, style: AppTextStyles.h2.copyWith(fontSize: 28)),
            const SizedBox(height: 4),
            Text(AppStrings.chooseCategory.tr, style: AppTextStyles.muted),
            const SizedBox(height: 16),
            Expanded(
              child: Obx(() {
                if (c.loading.value) return const LoadingView();
                if (c.errorMsg.value != null) {
                  return ErrorView(message: c.errorMsg.value!, onRetry: c.load);
                }
                return RefreshIndicator(
                  color: AppColors.burgundy,
                  onRefresh: c.load,
                  child: GridView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 24),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 260,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 1.15,
                    ),
                    itemCount: c.categories.length,
                    itemBuilder: (_, i) {
                      final cat = c.categories[i];
                      return InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => Get.toNamed(AppRoutes.categoryBooks,
                            arguments: cat),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: AppColors.burgundy,
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: Icon(categoryIcon(cat.id),
                                    size: 22, color: AppColors.cream),
                              ),
                              const Spacer(),
                              Text(cat.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.title),
                              const SizedBox(height: 2),
                              Text(booksCountText(cat.booksCount ?? 0),
                                  style: AppTextStyles.muted
                                      .copyWith(fontSize: 12)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}