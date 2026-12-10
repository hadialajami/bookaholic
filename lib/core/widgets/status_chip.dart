import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_enums.dart';
import '../constants/app_text_styles.dart';

class StatusChip extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;

  const StatusChip({super.key, required this.text, required this.bg, required this.fg});


  factory StatusChip.order(OrderStatus s) =>
      StatusChip(text: s.label, bg: s.color, fg: AppColors.deep);


  factory StatusChip.payment(PaymentStatus s) => StatusChip(
        text: s.label,
        bg: s.color,
        fg: s == PaymentStatus.paid ? AppColors.green : AppColors.error,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
      child: Text(text,
          style: AppTextStyles.muted
              .copyWith(color: fg, fontSize: 12, fontWeight: FontWeight.w700)),
    );
  }
}