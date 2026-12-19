import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../controllers/books_controller.dart';

/// حوار إضافة / تعديل كتاب (الحقول والأخطاء من الكنترولر)
class BookFormDialog extends StatelessWidget {
  const BookFormDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AdminBooksController>();

    return Dialog(
      backgroundColor: AppColors.card,
      insetPadding: const EdgeInsets.all(24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        side: const BorderSide(color: AppColors.border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // العنوان وزر الإغلاق
              Row(
                children: [
                  Expanded(
                    child: Text(
                      (c.editing == null
                              ? AppStrings.addBook
                              : AppStrings.editBook)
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

              // الاسم والمؤلف
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16,
                children: [
                  Expanded(
                    child: Obx(() => AppTextField(
                          label: AppStrings.bookName.tr,
                          controller: c.nameCtrl,
                          errorText: c.errors['name'],
                          onChanged: (_) => c.clearError('name'),
                        )),
                  ),
                  Expanded(
                    child: Obx(() => AppTextField(
                          label: AppStrings.bookAuthor.tr,
                          controller: c.authorCtrl,
                          errorText: c.errors['author'],
                          onChanged: (_) => c.clearError('author'),
                        )),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // التصنيف (شرائح)
              Text(AppStrings.bookCategory.tr,
                  style: AppTextStyles.body
                      .copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Obx(() => Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final cat in c.categories)
                        _chip(cat.name, c.formCategoryId.value == cat.id,
                            () => c.selectCategory(cat.id)),
                    ],
                  )),
              Obx(() {
                final err = c.errors['category'];
                if (err == null) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(err,
                      style: AppTextStyles.muted
                          .copyWith(color: AppColors.error, fontSize: 12)),
                );
              }),
              const SizedBox(height: 16),

              // الكمية والسعر
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16,
                children: [
                  Expanded(
                    child: Obx(() => AppTextField(
                          label: AppStrings.bookQuantity.tr,
                          controller: c.qtyCtrl,
                          errorText: c.errors['qty'],
                          keyboardType: TextInputType.number,
                          ltr: true,
                          onChanged: (_) => c.clearError('qty'),
                        )),
                  ),
                  Expanded(
                    child: Obx(() => AppTextField(
                          label: AppStrings.bookPrice.tr,
                          controller: c.priceCtrl,
                          errorText: c.errors['price'],
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          ltr: true,
                          onChanged: (_) => c.clearError('price'),
                        )),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // الوصف
              Obx(() => AppTextField(
                    label: AppStrings.bookDescription.tr,
                    controller: c.descCtrl,
                    errorText: c.errors['desc'],
                    maxLines: 4,
                    onChanged: (_) => c.clearError('desc'),
                  )),
              const SizedBox(height: 24),

              // الأزرار
              Row(
                spacing: 12,
                children: [
                  SizedBox(
                    width: 180,
                    child: Obx(() => AppButton(
                          label: AppStrings.saveBook.tr,
                          loading: c.isSaving.value,
                          onPressed: c.save,
                        )),
                  ),
                  SizedBox(
                    width: 120,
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
}