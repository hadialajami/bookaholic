import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../controllers/admin_categories_controller.dart';

/// حوار إضافة / تعديل تصنيف (الحقول والأخطاء من الكنترولر)
class CategoryDialog extends StatelessWidget {
  const CategoryDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AdminCategoriesController>();

    return Dialog(
      backgroundColor: AppColors.card,
      insetPadding: const EdgeInsets.all(24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        side: const BorderSide(color: AppColors.border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      (c.editing == null
                              ? AppStrings.addCategory
                              : AppStrings.editCategory)
                          .tr,
                      style: AppTextStyles.h2,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Obx(() => AppTextField(
                    label: AppStrings.categoryNameAr.tr,
                    controller: c.arCtrl,
                    errorText: c.arError.value,
                    onChanged: (_) => c.arError.value = null,
                  )),
              const SizedBox(height: 16),
              Obx(() => AppTextField(
                    label: AppStrings.categoryNameEn.tr,
                    controller: c.enCtrl,
                    errorText: c.enError.value,
                    ltr: true,
                    onChanged: (_) => c.enError.value = null,
                  )),
              const SizedBox(height: 24),
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: AppButton(
                      label: AppStrings.save.tr,
                      onPressed: c.save,
                    ),
                  ),
                  Expanded(
                    child: AppButton(
                      label: AppStrings.cancel.tr,
                      outlined: true,
                      onPressed: () => Get.back(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}