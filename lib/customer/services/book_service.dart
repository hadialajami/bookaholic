import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/models/book_model.dart';
import '../../core/services/api_service.dart';

/// الكتب والبحث (قراءة فقط للزبون)
class CustomerBookService extends GetxService {
  final ApiService _api = Get.find<ApiService>();

  /// GET /books
  Future<List<BookModel>> fetchBooks() async {
    final res = await _api.get(ApiConstants.books);
    return _books(res.list);
  }

  /// GET /books/{id}
  Future<BookModel> fetchBook(int id) async {
    final res = await _api.get(ApiConstants.book(id));
    return BookModel.fromJson(res.map);
  }

  /// GET /search/books?search=  (باسم الكتاب أو التصنيف، عربي أو إنجليزي)
  Future<List<BookModel>> search(String query) async {
    final res =
        await _api.get(ApiConstants.searchBooks, query: {'search': query});
    return _books(res.list);
  }

  List<BookModel> _books(List raw) =>
      raw.map((e) => BookModel.fromJson(e as Map<String, dynamic>)).toList();
}