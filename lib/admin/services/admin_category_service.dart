import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';
import '../../core/services/api_service.dart';

class CategoryService {
  ApiService get _api => Get.find<ApiService>();

  Future<List<CategoryModel>> getAll() async {
    final res = await _api.get(ApiConstants.categories);
    final d = res.data;
    final items = d is List ? d : (d is Map && d['data'] is List ? d['data'] as List : []);
    return items
        .map((e) => CategoryModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<void> create(String arabic, String english) async {
    await _api.post(ApiConstants.categories,
        body: {'ArabicType': arabic, 'EnglishType': english});
  }

  Future<void> update(int id, String arabic, String english) async {
    await _api.put(ApiConstants.category(id),
        body: {'ArabicType': arabic, 'EnglishType': english});
  }

  Future<void> delete(int id) async {
    await _api.delete(ApiConstants.category(id));
  }

  /// الباك ما بيرجّع عدد الكتب، فمنحسبه من قائمة الكتب
  static List<CategoryModel> withCounts(
      List<CategoryModel> cats, List<BookModel> books) {
    final counts = <int, int>{};
    for (final b in books) {
      counts[b.categoryId] = (counts[b.categoryId] ?? 0) + 1;
    }
    return cats.map((c) => c.copyWith(booksCount: counts[c.id] ?? 0)).toList();
  }
}