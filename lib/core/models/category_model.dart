import 'package:get/get.dart';

class CategoryModel {
  final int id;
  final String nameAr;
  final String nameEn;

  const CategoryModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  // الاسم حسب اللغة الحالية
  String get name {
    final isAr = Get.locale?.languageCode == 'ar';
    final value = isAr ? nameAr : nameEn;
    return value.isNotEmpty ? value : (nameAr.isNotEmpty ? nameAr : nameEn);
  }

  factory CategoryModel.fromJson(Map<String, dynamic> j) => CategoryModel(
        id: int.parse(j['id'].toString()),
        nameAr: j['name_ar']?.toString() ?? j['name']?.toString() ?? '',
        nameEn: j['name_en']?.toString() ?? j['name']?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name_ar': nameAr,
        'name_en': nameEn,
      };
}