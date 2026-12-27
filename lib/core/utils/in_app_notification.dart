import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/app_text_styles.dart';

/// إشعار يظهر من أعلى الشاشة (داخل التطبيق)، يُغلق بالسحب للأعلى أو بالضغط عليه
class InAppNotification {
  InAppNotification._();

  /// إشعار رمز التحقق (OTP): يبقى 25 ثانية حتى يلحق المستخدم يدخله
  static void showOtp(String code) {
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();

    Get.rawSnackbar(
      snackPosition: SnackPosition.TOP,
      snackStyle: SnackStyle.FLOATING,
      backgroundColor: AppColors.deep,
      borderRadius: 18,
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      maxWidth: 560,
      duration: const Duration(seconds: 25),
      isDismissible: true,
      dismissDirection: DismissDirection.up,
      animationDuration: const Duration(milliseconds: 450),
      onTap: (_) => Get.closeCurrentSnackbar(),
      messageText: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
                color: AppColors.cream, shape: BoxShape.circle),
            child: const Icon(Icons.notifications_active_rounded,
                size: 22, color: AppColors.burgundy),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(AppStrings.otpNoticeTitle.tr,
                    style: AppTextStyles.body.copyWith(
                        color: AppColors.cream, fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(AppStrings.otpNoticeShort.tr,
                    style: AppTextStyles.muted
                        .copyWith(color: AppColors.cream.withOpacity(0.75))),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // الرمز بخط كبير ومتباعد (دائماً من اليسار لليمين)
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(code,
                style: AppTextStyles.h2.copyWith(
                    color: AppColors.cream, fontSize: 24, letterSpacing: 3)),
          ),
        ],
      ),
    );
  }
}