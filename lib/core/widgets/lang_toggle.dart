import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../localization/locale_controller.dart';

class LangToggle extends StatelessWidget {
  final Color color;

  const LangToggle({super.key, this.color = AppColors.burgundy});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<LocaleController>();

    return Obx(() {
      final label = c.isArabic ? 'English' : 'العربية';
      return InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => c.changeLanguage(c.isArabic ? 'en' : 'ar'),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: color.withValues(alpha: 0.4)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.language_rounded, size: 20, color: color),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.body.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
