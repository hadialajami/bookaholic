import 'package:get/get.dart';
import '../constants/app_strings.dart';

/// «كتاب واحد» / «كتابان» / «5 كتب» / «12 كتاباً» حسب العدد واللغة
String booksCountText(int n) {
  if (n <= 0) return AppStrings.noBooksYet.tr;
  if (n == 1) return AppStrings.oneBook.tr;
  if (n == 2) return AppStrings.twoBooks.tr;
  final many = Get.locale?.languageCode == 'ar' && n > 10;
  return (many ? AppStrings.nBooksMany : AppStrings.nBooks)
      .trParams({'n': '$n'});
}