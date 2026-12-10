import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class AppSnack {
  AppSnack._();

  static void ok(String msg, {String? actionLabel, VoidCallback? onAction}) =>
      _show(msg, AppColors.deep, Icons.check_rounded, AppColors.burgundy,
          actionLabel, onAction);

  static void err(String msg, {String? actionLabel, VoidCallback? onAction}) =>
      _show(msg, AppColors.snackErr, Icons.warning_amber_rounded,
          AppColors.snackErr, actionLabel, onAction);

  static void info(String msg, {String? actionLabel, VoidCallback? onAction}) =>
      _show(msg, AppColors.snackInfo, Icons.info_outline_rounded,
          AppColors.deep, actionLabel, onAction);

  static void _show(String msg, Color bg, IconData icon, Color iconColor,
      String? actionLabel, VoidCallback? onAction) {
    // لا نكدّس الرسائل: الجديدة تحلّ محل القديمة
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();

    Get.rawSnackbar(
      backgroundColor: bg,
      borderRadius: 16,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      maxWidth: 560, 
      duration: const Duration(milliseconds: 3800),
      snackPosition: SnackPosition.BOTTOM,
      snackStyle: SnackStyle.FLOATING,
      isDismissible: true,
      messageText: Row(
        children: [
      
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
                color: AppColors.cream, shape: BoxShape.circle),
            child: Icon(icon, size: 17, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              msg,
              style: AppTextStyles.body.copyWith(
                  color: AppColors.cream, fontWeight: FontWeight.w600),
            ),
          ),
          if (actionLabel != null)
            TextButton(
              onPressed: () {
                Get.closeCurrentSnackbar();
                onAction?.call();
              },
              child: Text(
                actionLabel,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.cream,
                  fontWeight: FontWeight.w800,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.cream,
                ),
              ),
            ),
        ],
      ),
    );
  }
}