import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/snackbar_helper.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  String? _nameError;
  String? _phoneError;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _submit() {
    final nameErr = Validators.required(_name.text);
    final phoneErr = Validators.phone(_phone.text);
    setState(() {
      _nameError = nameErr;
      _phoneError = phoneErr;
    });
    if (nameErr != null || phoneErr != null) {
      AppSnack.err(AppStrings.sendFailed.tr);
      return;
    }
    // TODO(ربط): إنشاء الحساب ثم صفحة التحقق
  }

  OutlineInputBorder _border(Color c) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(36),
        borderSide: BorderSide(color: c),
      );

  Widget _divider() => Container(
        width: 1,
        height: 22,
        margin: const EdgeInsets.symmetric(horizontal: 12),
        color: AppColors.cream.withOpacity(0.5),
      );

  @override
  Widget build(BuildContext context) {
    const errorColor = Color(0xFFF0A59C);
    final hintStyle = AppTextStyles.muted
        .copyWith(color: AppColors.cream.withOpacity(0.75));
    final fieldText =
        AppTextStyles.body.copyWith(color: AppColors.cream, fontSize: 16);
    final fieldHint = AppTextStyles.body
        .copyWith(color: AppColors.cream.withOpacity(0.45), fontSize: 16);
    final errorStyle = AppTextStyles.muted
        .copyWith(color: errorColor, fontWeight: FontWeight.w600);

    return Scaffold(
      backgroundColor: AppColors.authBg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AppAssets.splashBg,
                    height: 160,
                    errorBuilder: (_, __, ___) => const Icon(
                        Icons.menu_book_rounded,
                        size: 100,
                        color: AppColors.cream),
                  ),
                  const SizedBox(height: 8),
                  Text(AppStrings.appName.tr,
                      style: AppTextStyles.wordmark.copyWith(fontSize: 40)),
                  const SizedBox(height: 28),

                  // حقل الاسم
                  TextField(
                    controller: _name,
                    keyboardType: TextInputType.name,
                    onChanged: (_) {
                      if (_nameError != null) setState(() => _nameError = null);
                    },
                    style: fieldText,
                    cursorColor: AppColors.cream,
                    decoration: InputDecoration(
                      hintText: AppStrings.fullName.tr,
                      hintStyle: fieldHint,
                      filled: true,
                      fillColor: AppColors.burgundy.withOpacity(0.5),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 18),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(width: 16),
                          const Icon(Icons.person_outline_rounded,
                              color: AppColors.cream, size: 22),
                          _divider(),
                        ],
                      ),
                      errorText: _nameError,
                      errorStyle: errorStyle,
                      border: _border(AppColors.cream.withOpacity(0.7)),
                      enabledBorder: _border(AppColors.cream.withOpacity(0.7)),
                      focusedBorder: _border(AppColors.cream),
                      errorBorder: _border(errorColor),
                      focusedErrorBorder: _border(errorColor),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // حقل الهاتف
                  TextField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    textDirection: TextDirection.ltr,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(9),
                    ],
                    onChanged: (_) {
                      if (_phoneError != null) {
                        setState(() => _phoneError = null);
                      }
                    },
                    style: fieldText,
                    cursorColor: AppColors.cream,
                    decoration: InputDecoration(
                      hintText: '9xx xxx xxx',
                      hintStyle: fieldHint,
                      filled: true,
                      fillColor: AppColors.burgundy.withOpacity(0.5),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 18),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(width: 16),
                          const Icon(Icons.phone_outlined,
                              color: AppColors.cream, size: 22),
                          _divider(),
                          Text('+963',
                              textDirection: TextDirection.ltr,
                              style: fieldText.copyWith(
                                  fontWeight: FontWeight.w700)),
                          const SizedBox(width: 12),
                        ],
                      ),
                      errorText: _phoneError,
                      errorMaxLines: 2,
                      errorStyle: errorStyle,
                      border: _border(AppColors.cream.withOpacity(0.7)),
                      enabledBorder: _border(AppColors.cream.withOpacity(0.7)),
                      focusedBorder: _border(AppColors.cream),
                      errorBorder: _border(errorColor),
                      focusedErrorBorder: _border(errorColor),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Text(AppStrings.registerHint.tr,
                      textAlign: TextAlign.center, style: hintStyle),
                  const SizedBox(height: 24),
                  AppButton(
                    label: AppStrings.register.tr,
                    onDark: true,
                    onPressed: _submit,
                  ),
                  const SizedBox(height: 28),
                  Text(AppStrings.haveAccount.tr, style: hintStyle),
                  const SizedBox(height: 12),
                  AppButton(
                    label: AppStrings.login.tr,
                    onDark: true,
                    outlined: true,
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}