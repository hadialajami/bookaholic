import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class AppTextField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final String? errorText; 
  final String? hint;
  final Widget? prefix; 
  final bool obscure; // كلمة مرور: يضيف زر إظهار/إخفاء تلقائياً
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  final bool ltr; // للهاتف وكلمة المرور: اتجاه الإدخال يسار-يمين دائماً
  final bool enabled;
  final bool onDark;

  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.errorText,
    this.hint,
    this.prefix,
    this.obscure = false,
    this.keyboardType,
    this.onChanged,
    this.maxLines = 1,
    this.ltr = false,
    this.enabled = true,
    this.onDark = false,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) {
    final labelColor = widget.onDark ? AppColors.cream : AppColors.text;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,
            style: AppTextStyles.body
                .copyWith(fontWeight: FontWeight.w700, color: labelColor)),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          enabled: widget.enabled,
          obscureText: _hidden,
          keyboardType: widget.keyboardType,
          onChanged: widget.onChanged,
          maxLines: widget.obscure ? 1 : widget.maxLines,
          textDirection: widget.ltr ? TextDirection.ltr : null,
          textAlign: widget.ltr ? TextAlign.start : TextAlign.start,
          style: AppTextStyles.body,
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: AppTextStyles.muted,
            errorText: widget.errorText,
            errorMaxLines: 3,
            errorStyle: AppTextStyles.muted
                .copyWith(color: AppColors.error, fontWeight: FontWeight.w600),
            prefixIcon: widget.prefix == null
                ? null
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Center(
                        widthFactor: 1, child: widget.prefix),
                  ),
            suffixIcon: widget.obscure
                ? IconButton(
                    icon: Icon(
                        _hidden
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.muted),
                    onPressed: () => setState(() => _hidden = !_hidden),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}