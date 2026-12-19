import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/models/book_model.dart';
import '../../core/services/api_service.dart';

class BookService {
  ApiService get _api => Get.find<ApiService>();

  Future<List<BookModel>> getAll() async {
    final res = await _api.get(ApiConstants.books);
    return _items(res.data)
        .map((e) => BookModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  // body: bookName, bookType, author, quantity, price, details
  Future<void> create(Map<String, dynamic> body) async {
    await _api.post(ApiConstants.books, body: body);
  }

  Future<void> update(int id, Map<String, dynamic> body) async {
    await _api.put(ApiConstants.book(id), body: body);
  }

  Future<void> delete(int id) async {
    await _api.delete(ApiConstants.book(id));
  }

  // الرد ممكن يكون قائمة مباشرة أو {data: [...]} إذا فيه ترقيم صفحات
  List _items(dynamic d) {
    if (d is List) return d;
    if (d is Map && d['data'] is List) return d['data'] as List;
    return [];
  }
}