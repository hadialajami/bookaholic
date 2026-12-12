import 'package:get/get.dart';

class CategoryModel {
  final int id;
  final String arabicType;
  final String englishType;
  final String? _typeName;
  final int? booksCount;

  const CategoryModel({
    required this.id,
    required this.arabicType,
    required this.englishType,
    String? typeName,
    this.booksCount,
  }) : _typeName = typeName;

  String get name {
    if (_typeName != null && _typeName!.isNotEmpty) return _typeName!;
    final isAr = Get.locale?.languageCode == 'ar';
    final v = isAr ? arabicType : englishType;
    return v.isNotEmpty ? v : (arabicType.isNotEmpty ? arabicType : englishType);
  }

  factory CategoryModel.fromJson(Map<String, dynamic> j) => CategoryModel(
        id: int.parse(j['id'].toString()),
        arabicType: j['ArabicType']?.toString() ?? '',
        englishType: j['EnglishType']?.toString() ?? '',
        typeName: j['typeName']?.toString(),
        booksCount: int.tryParse(j['books_count']?.toString() ?? ''),
      );

  Map<String, dynamic> toJson() => {
        'ArabicType': arabicType,
        'EnglishType': englishType,
      };

  CategoryModel copyWith({int? booksCount}) => CategoryModel(
        id: id,
        arabicType: arabicType,
        englishType: englishType,
        typeName: _typeName,
        booksCount: booksCount ?? this.booksCount,
      );
}