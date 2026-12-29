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
    return out.replaceAll('٫', '.');
  }

  /// يحوّل الأرقام العربية لأرقام عادية قبل تحويل النص لرقم
  static String toLatinNumber(String v) => _digits(v.trim());

  static const int maxQuantity = 10000;
  static const int maxPrice = 1000;

  static final RegExp _letter = RegExp(r'[A-Za-z\u0621-\u064A]');

  static String? _length(String v, int min, int max) {
    if (v.length < min) {
      return AppStrings.textTooShort.trParams({'min': '$min'});
    }
    if (v.length > max) {
      return AppStrings.textTooLong.trParams({'max': '$max'});
    }
    return null;
  }

  static String? bookName(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return AppStrings.nameEmpty.tr;
    // عنوان من أرقام فقط مقبول (مثل 1984)
    if (!_letter.hasMatch(s) && !RegExp(r'\d').hasMatch(_digits(s))) {
      return AppStrings.nameNoText.tr;
    }
    return _length(s, 2, 150);
  }

  static String? author(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return AppStrings.authorEmpty.tr;
    if (RegExp(r'\d').hasMatch(_digits(s))) return AppStrings.authorDigits.tr;
    if (!_letter.hasMatch(s)) return AppStrings.authorNoText.tr;
    return _length(s, 2, 100);
  }

  static String? description(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return AppStrings.descEmpty.tr;
    return _length(s, 10, 1000);
  }

  static String? categoryArabic(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return AppStrings.catArEmpty.tr;
    if (!RegExp(r'^[\u0621-\u0652 ]+$').hasMatch(s)) {
      return AppStrings.catArOnly.tr;
    }
    return _length(s, 2, 50);
  }

  static String? categoryEnglish(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return AppStrings.catEnEmpty.tr;
    if (!RegExp(r'^[A-Za-z &\-]+$').hasMatch(s)) {
      return AppStrings.catEnOnly.tr;
    }
    return _length(s, 2, 50);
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
    if (v == null || v.trim().isEmpty) return AppStrings.phoneEmpty.tr;
    final raw = _digits(v).replaceAll(RegExp(r'[\s\-]'), '');
    if (!RegExp(r'^\+?\d+$').hasMatch(raw)) return AppStrings.phoneChars.tr;
    final p = normalizePhone(v);
    if (!p.startsWith('9')) return AppStrings.phoneStart.tr;
    if (p.length < 9) return AppStrings.phoneShort.tr;
    if (p.length > 9) return AppStrings.phoneLong.tr;
    return null;
  }

  static String? password(String? v) {
    if (v == null || v.isEmpty) return AppStrings.passEmpty.tr;
    if (v.length < 6) return AppStrings.shortPassword.tr;
    return null;
  }

  static String? confirmPassword(String? v, String original) {
    if (v == null || v.isEmpty) return AppStrings.required.tr;
    if (v != original) return AppStrings.passwordMismatch.tr;
    return null;
  }


  static String? positiveInt(String? v) {
    final s = _digits((v ?? '').trim());
    if (s.isEmpty) return AppStrings.qtyEmpty.tr;
    if (RegExp(r'^-\s*\d+([.,]\d+)?$').hasMatch(s)) {
      return AppStrings.qtyNegative.tr;
    }
    if (RegExp(r'^\d+[.,،]\d*$').hasMatch(s)) return AppStrings.qtyDecimal.tr;
    if (!RegExp(r'^\d+$').hasMatch(s)) return AppStrings.qtyNotNumber.tr;
    final n = int.tryParse(s);
    if (n == null || n > maxQuantity) {
      return AppStrings.qtyTooLarge.trParams({'max': '$maxQuantity'});
    }
    return null;
  }

  static String? positiveNumber(String? v) {
    final s = _digits((v ?? '').trim());
    if (s.isEmpty) return AppStrings.priceEmpty.tr;
    if (RegExp(r'^-\s*\d+([.,]\d+)?$').hasMatch(s)) {
      return AppStrings.priceNegative.tr;
    }
    if (s.contains(',') || s.contains('،')) return AppStrings.priceComma.tr;
    if (!RegExp(r'^\d+(\.\d+)?$').hasMatch(s)) {
      return AppStrings.priceNotNumber.tr;
    }
    if (double.parse(s) <= 0) return AppStrings.priceZero.tr;
    if (double.parse(s) > maxPrice) {
      return AppStrings.priceTooLarge.trParams({'max': '$maxPrice'});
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