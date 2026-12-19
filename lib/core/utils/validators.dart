import 'package:get/get.dart';
import '../constants/app_strings.dart';

class Validators {
  Validators._();


  static String _digits(String s) {
    const ar = '٠١٢٣٤٥٦٧٨٩';
    var out = s;
    for (var i = 0; i < ar.length; i++) {
      out = out.replaceAll(ar[i], i.toString());
    }
    return out;
  }

  static String normalizePhone(String v) {
    var p = _digits(v).replaceAll(RegExp(r'[\s\-]'), '');
    if (p.startsWith('+963')) p = p.substring(4);
    if (p.startsWith('00963')) p = p.substring(5);
    if (p.startsWith('0')) p = p.substring(1);
    return p;
  }

  // حقل مطلوب. messageKey لرسالة خاصة بالحقل (مثل «اسم الكتاب مطلوب»)
  static String? required(String? v, {String messageKey = AppStrings.required}) {
    if (v == null || v.trim().isEmpty) return messageKey.tr;
    return null;
  }


  static String? phone(String? v) {
    if (v == null || v.trim().isEmpty) return AppStrings.required.tr;
    if (!RegExp(r'^9\d{8}$').hasMatch(normalizePhone(v))) {
      return AppStrings.invalidPhone.tr;
    }
    return null;
  }

  static String? password(String? v) {
    if (v == null || v.isEmpty) return AppStrings.required.tr;
    if (v.length < 6) return AppStrings.shortPassword.tr;
    return null;
  }

  static String? confirmPassword(String? v, String original) {
    if (v == null || v.isEmpty) return AppStrings.required.tr;
    if (v != original) return AppStrings.passwordMismatch.tr;
    return null;
  }


  static String? positiveInt(String? v) {
    if (v == null || v.trim().isEmpty) return AppStrings.required.tr;
    if (!RegExp(r'^\d+$').hasMatch(_digits(v.trim()))) {
      return AppStrings.invalidQuantity.tr;
    }
    return null;
  }

  static String? positiveNumber(String? v) {
    if (v == null || v.trim().isEmpty) return AppStrings.required.tr;
    if (!RegExp(r'^\d+(\.\d+)?$').hasMatch(_digits(v.trim()))) {
      return AppStrings.invalidPrice.tr;
    }
    return null;
  }
    // رمز التأكيد: 6 أرقام بالضبط
  static String? otp(String? v) {
    if (v == null || v.trim().isEmpty) return AppStrings.required.tr;
    if (!RegExp(r'^\d{6}$').hasMatch(_digits(v.trim()))) {
      return AppStrings.invalidOtp.tr;
    }
    return null;
  }
}