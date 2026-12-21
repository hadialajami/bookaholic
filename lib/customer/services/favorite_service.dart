import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/models/book_model.dart';
import '../../core/services/api_service.dart';

/// المفضلة
class CustomerFavoritesService extends GetxService {
  final ApiService _api = Get.find<ApiService>();

  /// GET /favorites (يرجّع كتباً بنفس شكل قائمة الكتب)
  Future<List<BookModel>> fetchFavorites() async {
    final res = await _api.get(ApiConstants.favorites);
    return res.list
        .map((e) => BookModel.fromJson(e as Map<String, dynamic>)
            .copyWith(isFavorite: true))
        .toList();
  }

  /// POST /favorites/toggle {bookId} ← data.isFav
  /// يرجّع true إذا أصبح الكتاب مفضلاً
  Future<bool> toggle(int bookId) async {
    final res =
        await _api.post(ApiConstants.favoritesToggle, body: {'bookId': bookId});
    return res.map['isFav'] == true;
  }
}