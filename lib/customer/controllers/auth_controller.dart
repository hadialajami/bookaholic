import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/core/widgets/confirm_dialog.dart';
import 'package:bookaholic/customer/services/auth_service.dart';
import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/user_model.dart';
import '../../core/utils/dialog_helper.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../core/utils/validators.dart';


class AuthController extends GetxController {
  final CustomerAuthService _service = Get.find<CustomerAuthService>();

  final loading = false.obs;
  final nameError = RxnString();
  final phoneError = RxnString();
  final passError = RxnString();
  final otpError = RxnString();

  // الرقم الذي ينتظر التأكيد، والرمز الذي وصل (لعرضه بشاشة التأكيد)
  String pendingPhone = '';
  final otpHint = RxnString();

  void clearErrors() {
    nameError.value = null;
    phoneError.value = null;
    passError.value = null;
    otpError.value = null;
  }

  // ===== دخول =====
  Future<void> login(String phone, String passcode) async {
    clearErrors();
    phoneError.value = Validators.phone(phone);
    passError.value = Validators.password(passcode);
    if (phoneError.value != null || passError.value != null) return;

    await _run(() async {
      final user = await _service.login(phone: phone, passcode: passcode);
      _goHome(user);
    });
  }

  // ===== تسجيل: ينتهي بشاشة التأكيد، بدون توكن =====
  Future<void> register(
      String name, String phone, String passcode, String confirm) async {
    clearErrors();
    nameError.value = Validators.required(name);
    phoneError.value = Validators.phone(phone);
    passError.value = Validators.password(passcode) ??
        Validators.confirmPassword(confirm, passcode);
    if (nameError.value != null ||
        phoneError.value != null ||
        passError.value != null) {
      return;
    }

    await _run(() async {
      final result = await _service.register(
          fullName: name, phone: phone, passcode: passcode);
      pendingPhone = phone;
      otpHint.value = result.otp;

      Get.toNamed(AppRoutes.otp);
      // الرمز يُعرض كإشعار داخل التطبيق حسب الباك
      AppDialog.info(
        title: AppStrings.otpNoticeTitle.tr,
        text: AppStrings.otpNoticeBody.trParams({'code': result.otp}),
      );
    });
  }

  // ===== تأكيد الرمز =====
  Future<void> verify(String otp) async {
    clearErrors();
    otpError.value = Validators.otp(otp);
    if (otpError.value != null) return;

    loading.value = true;
    try {
      final user = await _service.verify(phone: pendingPhone, otp: otp);
      otpHint.value = null;
      _goHome(user);
    } on ApiException catch (e) {
      if (e.isConflict) {
        // الحساب مفعّل مسبقاً: لا حاجة للرمز، يسجّل دخول
        AppSnack.info(AppStrings.accountActive.tr);
        Get.offAllNamed(AppRoutes.login);
      } else if (e.isValidation) {
        otpError.value = e.fieldError('otp') ?? e.message; // رمز غلط
      } else {
        AppSnack.err(e.message); // 404 رقم غير موجود، أو خطأ اتصال
      }
    } finally {
      loading.value = false;
    }
  }

  // ===== خروج =====
  Future<void> logout() async {
    await _service.logout();
    Get.offAllNamed(AppRoutes.login);
  }

  void _goHome(UserModel user) {
    // الواجهة حسب الدور: owner للمدير، customer للزبون
    Get.offAllNamed(user.isOwner ? AppRoutes.adminDashboard : AppRoutes.home);
  }

  // ينفّذ العملية مع loading ويحوّل ApiException إلى أخطاء الشاشة
  Future<void> _run(Future<void> Function() action) async {
    loading.value = true;
    try {
      await action();
    } on ApiException catch (e) {
      if (e.isValidation && e.fieldErrors.isNotEmpty) {
        nameError.value = e.fieldError('fullName');
        phoneError.value = e.fieldError('phoneNu');
        passError.value = e.fieldError('passcode');
      }
      // 403 (حساب غير مؤكد) وغيره: الرسالة من الباك بلغة الهيدر
      AppSnack.err(e.message);
    } finally {
      loading.value = false;
    }
  }
}