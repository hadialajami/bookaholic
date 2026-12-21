import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../controllers/auth_controller.dart';

class OtpView extends StatefulWidget {
  const OtpView({super.key});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final AuthController c = Get.find<AuthController>();
  static const int _len = 6;
  String _code = '';

  @override
  void initState() {
    super.initState();
    c.clearErrors();
  }

  void _add(String d) {
    if (_code.length >= _len) return;
    c.otpError.value = null;
    setState(() => _code += d);
  }

  void _delete() {
    if (_code.isEmpty) return;
    c.otpError.value = null;
    setState(() => _code = _code.substring(0, _code.length - 1));
  }

  // 912345678 -> +963 912 345 678
  String get _phoneText {
    final p = c.pendingPhone;
    if (p.length != 9) return '+963 $p';
    return '+963 ${p.substring(0, 3)} ${p.substring(3, 6)} ${p.substring(6)}';
  }

  Widget _key({String? label, IconData? icon, VoidCallback? onTap}) {
    final isAction = label == null && icon != null;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: SizedBox(
          height: 56,
          child: Material(
            color: isAction ? AppColors.sand : AppColors.card,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: onTap,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: isAction
                    ? Icon(icon, color: AppColors.burgundy)
                    : Text(label!,
                        style: AppTextStyles.title.copyWith(fontSize: 20)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _spacerKey() => const Expanded(child: SizedBox(height: 66));

  Widget _row(List<String> digits) => Row(
        children: [for (final d in digits) _key(label: d, onTap: () => _add(d))],
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // زر الرجوع
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Get.back(),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.arrow_back_rounded,
                          color: AppColors.burgundy),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // أيقونة الدرع
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: AppColors.sand,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Icon(Icons.gpp_good_outlined,
                        size: 34, color: AppColors.burgundy),
                  ),
                  const SizedBox(height: 18),
                  Text(AppStrings.otpTitle.tr, style: AppTextStyles.h2),
                  const SizedBox(height: 8),
                  Text(AppStrings.otpSubtitle.tr,
                      style: AppTextStyles.muted.copyWith(height: 1.6)),
                  const SizedBox(height: 2),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(_phoneText,
                        style: AppTextStyles.body
                            .copyWith(fontWeight: FontWeight.w800)),
                  ),

                  // الرمز كإشعار داخل التطبيق (حسب الباك)
                  Obx(() {
                    final hint = c.otpHint.value;
                    if (hint == null) return const SizedBox.shrink();
                    return Container(
                      margin: const EdgeInsets.only(top: 14),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.notifications_active_outlined,
                              size: 20, color: AppColors.burgundy),
                          const SizedBox(width: 8),
                          Text(
                            AppStrings.yourCode.trParams({'code': hint}),
                            style: AppTextStyles.body
                                .copyWith(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 24),

                  // خانات الرمز
                  Obx(() {
                    final hasError = c.otpError.value != null;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(_len, (i) {
                              final filled = i < _code.length;
                              final borderColor = hasError
                                  ? AppColors.error
                                  : (filled
                                      ? AppColors.burgundy
                                      : AppColors.border);
                              return Container(
                                width: 46,
                                height: 58,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppColors.card,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: borderColor,
                                      width: filled || hasError ? 1.6 : 1),
                                ),
                                child: Text(filled ? _code[i] : '',
                                    style: AppTextStyles.h2),
                              );
                            }),
                          ),
                        ),
                        if (hasError) ...[
                          const SizedBox(height: 10),
                          Text(c.otpError.value!,
                              style: AppTextStyles.muted.copyWith(
                                  color: AppColors.error,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ],
                    );
                  }),

                  const SizedBox(height: 22),

                  // لوحة الأرقام
                  _row(['1', '2', '3']),
                  _row(['4', '5', '6']),
                  _row(['7', '8', '9']),
                  Row(children: [
                    _spacerKey(),
                    _key(label: '0', onTap: () => _add('0')),
                    _key(icon: Icons.backspace_outlined, onTap: _delete),
                  ]),

                  const SizedBox(height: 16),
                  Obx(() => AppButton(
                        label: AppStrings.confirmCode.tr,
                        loading: c.loading.value,
                        onPressed:
                            _code.length == _len ? () => c.verify(_code) : null,
                      )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}