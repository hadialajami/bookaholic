import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';
import '../../core/services/api_service.dart';

/// التصنيفات (قراءة فقط للزبون)
class CustomerCategoryService extends GetxService {
  final ApiService _api = Get.find<ApiService>();

  /// GET /categories
  Future<List<CategoryModel>> fetchCategories() async {
    final res = await _api.get(ApiConstants.categories);
    return res.list
        .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// GET /categories/{id}/books (الباك يرجّع المتوفرة فقط، الكمية > 0)
  Future<List<BookModel>> fetchBooksByCategory(int categoryId) async {
    final res = await _api.get(ApiConstants.booksByCategory(categoryId));
    return res.list
        .map((e) => BookModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}