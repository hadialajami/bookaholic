import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../../core/utils/validators.dart';

class AdminAuthController extends GetxController {
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxnString phoneError = RxnString();
  final RxnString passError = RxnString();

  Future<void> login() async {
    // 1) تحقق محلي من الحقول
    phoneError.value = Validators.phone(phoneCtrl.text);
    passError.value = Validators.password(passCtrl.text);
    if (phoneError.value != null || passError.value != null) return;

    isLoading.value = true;
    try {
      // TODO: استدعاء auth_service تبع المدير: login(phone, password)
      // بعد الرد: إذا الدور مو owner:
      //   passError.value = AppStrings.notAdmin.tr;  ثم logout() وreturn
      // وإذا الخادم رجّع خطأ بيانات: اعرضه تحت حقل كلمة المرور.

      await Future.delayed(const Duration(milliseconds: 600)); // مؤقت
      Get.offAllNamed(AppRoutes.adminDashboard);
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