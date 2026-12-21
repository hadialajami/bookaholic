import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

/// زر مربع بحواف مدوّرة (رجوع، سلة...) مع شارة عدد اختيارية
class SquareButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final int badge;

  const SquareButton(
      {super.key, required this.icon, required this.onTap, this.badge = 0});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: SizedBox(
        width: 46,
        height: 46,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(icon, color: AppColors.burgundy),
            ),
            if (badge > 0)
              PositionedDirectional(
                top: -6,
                start: -6,
                child: Container(
                  constraints:
                      const BoxConstraints(minWidth: 20, minHeight: 20),
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                      color: AppColors.burgundy, shape: BoxShape.circle),
                  child: Text('$badge',
                      style: AppTextStyles.muted.copyWith(
                          color: AppColors.cream,
                          fontSize: 11,
                          fontWeight: FontWeight.w700)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}