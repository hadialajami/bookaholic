import 'package:bookaholic/admin/services/admin_auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../../core/services/api_exception.dart';
import '../../core/utils/validators.dart';

class AdminAuthController extends GetxController {
  final AdminAuthService _auth = Get.find<AdminAuthService>();

  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxnString phoneError = RxnString();
  final RxnString passError = RxnString();

  Future<void> login() async {
    if (isLoading.value) return;

    // 1) تحقق محلي من الحقول
    phoneError.value = Validators.phone(phoneCtrl.text);
    passError.value = Validators.password(passCtrl.text);
    if (phoneError.value != null || passError.value != null) return;

    isLoading.value = true;
    try {
      // الباك بيستقبل الرقم بصيغة 0912345678 (10 خانات)
      final phone = '0${Validators.normalizePhone(phoneCtrl.text)}';
      await _auth.login(phone, passCtrl.text);
      Get.offAllNamed(AppRoutes.adminDashboard);
    } on ApiException catch (e) {
      // أخطاء الحقول من الباك (422)
      phoneError.value = e.fieldError('phoneNu');
      passError.value = e.fieldError('passcode');
      // أي خطأ تاني (بيانات غلط، مو مدير، حساب مو مفعل، انقطاع...)
      if (phoneError.value == null && passError.value == null) {
        passError.value = e.message;
      }
    } finally {
      isLoading.value = false;
    }
  }

  void clearErrors() {
    phoneError.value = null;
    passError.value = null;
  }

  @override
  void onClose() {
    phoneCtrl.dispose();
    passCtrl.dispose();
    super.onClose();
  }
}
