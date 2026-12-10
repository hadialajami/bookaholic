import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../constants/app_text_styles.dart';

class AppDialog {
  AppDialog._();

 
  static Future<bool> confirm({
    required String title,
    required String text,
    String? okLabel,
    String? cancelLabel,
    bool danger = false, 
    IconData? icon,
  }) async {
    final result = await Get.dialog<bool>(
      _DialogBody(
        title: title,
        text: text,
        okLabel: okLabel ?? AppStrings.ok.tr,
        cancelLabel: cancelLabel ?? AppStrings.cancel.tr,
        danger: danger,
        icon: icon ?? (danger ? Icons.delete_outline_rounded : Icons.help_outline_rounded),
      ),
    );
    return result ?? false;
  }


  static Future<void> info({
    required String title,
    required String text,
    String? okLabel,
    IconData icon = Icons.info_outline_rounded,
  }) async {
    await Get.dialog<void>(
      _DialogBody(
        title: title,
        text: text,
        okLabel: okLabel ?? AppStrings.ok.tr,
        cancelLabel: null, 
        danger: false,
        icon: icon,
      ),
    );
  }
}

class _DialogBody extends StatelessWidget {
  final String title;
  final String text;
  final String okLabel;
  final String? cancelLabel;
  final bool danger;
  final IconData icon;

  const _DialogBody({
    required this.title,
    required this.text,
    required this.okLabel,
    required this.cancelLabel,
    required this.danger,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final accent = danger ? AppColors.error : AppColors.burgundy;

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
          padding: const EdgeInsets.fromLTRB(24, 26, 24, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: danger ? AppColors.unpaidBg : AppColors.sand,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(icon, size: 28, color: accent),
              ),
              const SizedBox(height: 14),
              Text(title, textAlign: TextAlign.center, style: AppTextStyles.title),
              const SizedBox(height: 8),
              Text(text,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.muted.copyWith(height: 1.7)),
              const SizedBox(height: 22),
              Row(
                children: [
                  if (cancelLabel != null) ...[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Get.back(result: false),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.burgundy,
                          side: const BorderSide(
                              color: AppColors.burgundy, width: 1.5),
                          minimumSize: const Size(0, AppSizes.buttonHeight),
                          shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppSizes.radiusField)),
                        ),
                        child: Text(cancelLabel!, style: AppTextStyles.button),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Get.back(result: true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accent,
                        foregroundColor: AppColors.cream,
                        minimumSize: const Size(0, AppSizes.buttonHeight),
                      ),
                      child: Text(okLabel, style: AppTextStyles.button),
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