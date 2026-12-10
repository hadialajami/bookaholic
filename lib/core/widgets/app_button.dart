import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_text_styles.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  final bool outlined;
  final bool danger;
  final bool onDark; 
  final IconData? icon;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
    this.outlined = false,
    this.danger = false,
    this.onDark = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final Color main = onDark
        ? AppColors.cream
        : (danger ? AppColors.error : AppColors.burgundy);
    final Color onMain = onDark ? AppColors.authBg : AppColors.cream;
    final shape = RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusField));
    final disabled = loading || onPressed == null;

    final Widget content = loading
        ? SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
                strokeWidth: 2.5, color: outlined ? main : onMain),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: 8)],
              Text(label, style: AppTextStyles.button),
            ],
          );

    final onTap = disabled ? null : onPressed; 

    if (outlined) {
      return OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: main,
          side: BorderSide(color: main, width: 1.5),
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          shape: shape,
        ),
        child: content,
      );
    }
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: main,
        foregroundColor: onMain,
    
        disabledBackgroundColor: loading ? main : AppColors.sand,
        disabledForegroundColor: loading ? onMain : AppColors.muted,
        minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
        shape: shape,
      ),
      child: content,
    );
  }
}