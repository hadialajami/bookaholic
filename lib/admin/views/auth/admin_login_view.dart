import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../controllers/admin_auth_controller.dart';

class AdminLoginView extends GetView<AdminAuthController> {
  const AdminLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // أول عنصر بالـ Row بيطلع يمين بالعربي: اللوحة الداكنة
      body: Row(
        children: [
          _brandPanel(),
          _form(),
        ],
      ),
    );
  }

  // ===== اللوحة الداكنة: الصورة + الاسم + العنوان الفرعي =====
  Widget _brandPanel() => Expanded(
        child: Container(
          color: AppColors.authBg,
          child: LayoutBuilder(
            builder: (context, box) {
              final w = box.maxWidth;
              // الأحجام بتتناسب مع عرض اللوحة (قريبة من التصميم)
              final imageWidth = (w * 0.45).clamp(140.0, 280.0).toDouble();
              final nameSize = (w * 0.11).clamp(32.0, 56.0).toDouble();

              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AppAssets.loginBook,
                      width: imageWidth,
                      errorBuilder: (_, error, _) {
                        // يطبع السبب الحقيقي بـ Debug Console
                        debugPrint('تعذر تحميل الصورة: $error');
                        return const Icon(Icons.menu_book_rounded,
                            size: 120, color: AppColors.cream);
                      },
                    ),
                    const SizedBox(height: 8),
                    Text(AppStrings.appName.tr,
                        style:
                            AppTextStyles.wordmark.copyWith(fontSize: nameSize)),
                    const SizedBox(height: 8),
                    Text(
                      AppStrings.adminPanel.tr,
                      style: AppTextStyles.body.copyWith(
                          color: AppColors.cream.withValues(alpha: 0.8),
                          fontSize: 14),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );

  // ===== نموذج الدخول =====
  Widget _form() => Expanded(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(AppStrings.adminLoginTitle.tr,
                      style: AppTextStyles.h2.copyWith(fontSize: 26)),
                  const SizedBox(height: 8),
                  Text(AppStrings.adminLoginSubtitle.tr,
                      style: AppTextStyles.muted),
                  const SizedBox(height: 28),
                  Obx(() => AppTextField(
                        label: AppStrings.phone.tr,
                        hint: '0912345678',
                        controller: controller.phoneCtrl,
                        errorText: controller.phoneError.value,
                        keyboardType: TextInputType.phone,
                        ltr: true,
                        prefix: const Icon(Icons.phone_outlined,
                            size: 20, color: AppColors.muted),
                        onChanged: (_) => controller.clearErrors(),
                      )),
                  const SizedBox(height: 20),
                  Obx(() => AppTextField(
                        label: AppStrings.password.tr,
                        hint: '••••••••',
                        controller: controller.passCtrl,
                        errorText: controller.passError.value,
                        obscure: true,
                        ltr: true,
                        prefix: const Icon(Icons.lock_outline_rounded,
                            size: 20, color: AppColors.muted),
                        onChanged: (_) => controller.clearErrors(),
                      )),
                  const SizedBox(height: 28),
                  Obx(() => AppButton(
                        label: AppStrings.login.tr,
                        loading: controller.isLoading.value,
                        onPressed: controller.login,
                      )),
                  const SizedBox(height: 16),
                  Text(AppStrings.adminLoginHint.tr,
                      style: AppTextStyles.muted.copyWith(fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      );
}