import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LocaleController extends GetxController {
  static const String _langKey = 'lang';
  final _box = GetStorage();

  final Rx<Locale> locale = LocaleController.savedLocale.obs;

  // اللغة المحفوظة، والعربي هو الافتراضي
  static Locale get savedLocale =>
      Locale(GetStorage().read<String>(_langKey) ?? 'ar');

  String get code => locale.value.languageCode;
  bool get isArabic => code == 'ar';

  void changeLanguage(String newCode) {
    locale.value = Locale(newCode);
    _box.write(_langKey, newCode);
    Get.updateLocale(locale.value);
  }
}