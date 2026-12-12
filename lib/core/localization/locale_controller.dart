import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../constants/api_constants.dart';
import '../services/storage_service.dart';

class LocaleController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  late final Rx<Locale> locale = Locale(_storage.lang).obs;

  static Locale get savedLocale =>
      Locale(GetStorage().read<String>(ApiConstants.langKey) ?? 'ar');

  String get code => locale.value.languageCode;
  bool get isArabic => code == 'ar';

  void changeLanguage(String newCode) {
    locale.value = Locale(newCode);
    _storage.saveLang(newCode);
    Get.updateLocale(locale.value);
  }
}