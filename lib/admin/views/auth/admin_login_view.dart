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

  Widget _brandPanel() => Expanded(
        child: Container(
          color: AppColors.authBg,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  AppAssets.logo,
                  width: 300,
                  errorBuilder: (_, _, _) => const Icon(
                      Icons.menu_book_rounded,
                      size: 120,
                      color: AppColors.cream),
                ),
                const SizedBox(height: 16),
                Text(AppStrings.appName.tr,
                    style: AppTextStyles.wordmark.copyWith(fontSize: 56)),
                const SizedBox(height: 8),
                Text(
                  AppStrings.adminPanel.tr,
                  style: AppTextStyles.body.copyWith(
                      color: AppColors.cream.withValues(alpha: 0.8)),
                ),
              ],
            ),
          ),
        ),
      );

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
                      style: AppTextStyles.h2.copyWith(fontSize: 30)),
                  const SizedBox(height: 8),
                  Text(AppStrings.adminLoginSubtitle.tr,
                      style: AppTextStyles.muted),
                  const SizedBox(height: 32),
                  Obx(() => AppTextField(
                        label: AppStrings.phone.tr,
                        controller: controller.phoneCtrl,
                        errorText: controller.phoneError.value,
                        keyboardType: TextInputType.phone,
                        ltr: true,
                        onChanged: (_) => controller.clearErrors(),
                      )),
                  const SizedBox(height: 20),
                  Obx(() => AppTextField(
                        label: AppStrings.password.tr,
                        controller: controller.passCtrl,
                        errorText: controller.passError.value,
                        obscure: true,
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