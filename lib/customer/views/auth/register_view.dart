import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../controllers/auth_controller.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final AuthController c = Get.find<AuthController>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _pass = TextEditingController();
  final _confirm = TextEditingController();
  bool _hidePass = true;
  bool _hideConfirm = true;

  static const Color _errorColor = Color(0xFFF0A59C);

  @override
  void initState() {
    super.initState();
    c.clearErrors();
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _pass.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() =>
      c.register(_name.text, _phone.text, _pass.text, _confirm.text);

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(36),
        borderSide: BorderSide(color: color),
      );

  Widget _divider() => Container(
        width: 1,
        height: 22,
        margin: const EdgeInsets.symmetric(horizontal: 12),
        color: AppColors.cream.withOpacity(0.5),
      );

  InputDecoration _decoration({
    required String hint,
    required Widget prefix,
    Widget? suffix,
    String? error,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.body
          .copyWith(color: AppColors.cream.withOpacity(0.45), fontSize: 16),
      filled: true,
      fillColor: AppColors.burgundy.withOpacity(0.5),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      prefixIcon: prefix,
      suffixIcon: suffix,
      errorText: error,
      errorMaxLines: 2,
      errorStyle: AppTextStyles.muted
          .copyWith(color: _errorColor, fontWeight: FontWeight.w600),
      border: _border(AppColors.cream.withOpacity(0.7)),
      enabledBorder: _border(AppColors.cream.withOpacity(0.7)),
      focusedBorder: _border(AppColors.cream),
      errorBorder: _border(_errorColor),
      focusedErrorBorder: _border(_errorColor),
    );
  }

  Widget _iconPrefix(IconData icon) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: 16),
          Icon(icon, color: AppColors.cream, size: 22),
          _divider(),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final fieldStyle =
        AppTextStyles.body.copyWith(color: AppColors.cream, fontSize: 16);
    final hintStyle = AppTextStyles.muted
        .copyWith(color: AppColors.cream.withOpacity(0.75));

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
                    height: 150,
                    errorBuilder: (_, __, ___) => const Icon(
                        Icons.menu_book_rounded,
                        size: 90,
                        color: AppColors.cream),
                  ),
                  const SizedBox(height: 8),
                  Text(AppStrings.appName.tr,
                      style: AppTextStyles.wordmark.copyWith(fontSize: 40)),
                  const SizedBox(height: 24),

                  // ===== الاسم =====
                  Obx(() => TextField(
                        controller: _name,
                        keyboardType: TextInputType.name,
                        onChanged: (_) => c.nameError.value = null,
                        style: fieldStyle,
                        cursorColor: AppColors.cream,
                        decoration: _decoration(
                          hint: AppStrings.fullName.tr,
                          error: c.nameError.value,
                          prefix: _iconPrefix(Icons.person_outline_rounded),
                        ),
                      )),

                  const SizedBox(height: 16),

                  // ===== الهاتف =====
                  Obx(() => TextField(
                        controller: _phone,
                        keyboardType: TextInputType.phone,
                        textDirection: TextDirection.ltr,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(9),
                        ],
                        onChanged: (_) => c.phoneError.value = null,
                        style: fieldStyle,
                        cursorColor: AppColors.cream,
                        decoration: _decoration(
                          hint: '9xx xxx xxx',
                          error: c.phoneError.value,
                          prefix: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(width: 16),
                              const Icon(Icons.phone_outlined,
                                  color: AppColors.cream, size: 22),
                              _divider(),
                              Text('+963',
                                  textDirection: TextDirection.ltr,
                                  style: fieldStyle.copyWith(
                                      fontWeight: FontWeight.w700)),
                              const SizedBox(width: 12),
                            ],
                          ),
                        ),
                      )),

                  const SizedBox(height: 16),

                  // ===== كلمة المرور =====
                  Obx(() => TextField(
                        controller: _pass,
                        obscureText: _hidePass,
                        textDirection: TextDirection.ltr,
                        onChanged: (_) => c.passError.value = null,
                        style: fieldStyle,
                        cursorColor: AppColors.cream,
                        decoration: _decoration(
                          hint: AppStrings.password.tr,
                          error: c.passError.value,
                          prefix: _iconPrefix(Icons.lock_outline_rounded),
                          suffix: IconButton(
                            icon: Icon(
                              _hidePass
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: AppColors.cream,
                            ),
                            onPressed: () =>
                                setState(() => _hidePass = !_hidePass),
                          ),
                        ),
                      )),

                  const SizedBox(height: 16),

                  // ===== تأكيد كلمة المرور =====
                  TextField(
                    controller: _confirm,
                    obscureText: _hideConfirm,
                    textDirection: TextDirection.ltr,
                    onChanged: (_) => c.passError.value = null,
                    onSubmitted: (_) => _submit(),
                    style: fieldStyle,
                    cursorColor: AppColors.cream,
                    decoration: _decoration(
                      hint: AppStrings.confirmPassword.tr,
                      prefix: _iconPrefix(Icons.lock_outline_rounded),
                      suffix: IconButton(
                        icon: Icon(
                          _hideConfirm
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.cream,
                        ),
                        onPressed: () =>
                            setState(() => _hideConfirm = !_hideConfirm),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Text(AppStrings.registerHint.tr,
                      textAlign: TextAlign.center, style: hintStyle),
                  const SizedBox(height: 24),

                  // ===== زر التسجيل =====
                  Obx(() => AppButton(
                        label: AppStrings.register.tr,
                        onDark: true,
                        loading: c.loading.value,
                        onPressed: _submit,
                      )),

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