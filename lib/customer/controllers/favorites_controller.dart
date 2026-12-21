import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/services/favorite_service.dart';
import 'package:get/get.dart';
import '../../core/utils/snackbar_helper.dart';
import '../data/dummy_data.dart';


/// المفضلة المشتركة بين الرئيسية وكتب التصنيف والبحث والتفاصيل
class FavoritesController extends GetxController {
  final favoriteIds = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    if (!kUseDummyData) load();
  }

  Future<void> load() async {
    try {
      final books = await Get.find<CustomerFavoritesService>().fetchFavorites();
      favoriteIds.assignAll(books.map((b) => b.id));
    } on ApiException catch (e) {
      AppSnack.err(e.message);
    }
  }

  bool isFav(int bookId) => favoriteIds.contains(bookId);

  Future<void> toggle(int bookId) async {
    if (kUseDummyData) {
      isFav(bookId) ? favoriteIds.remove(bookId) : favoriteIds.add(bookId);
      return;
    }
    try {
      final nowFav = await Get.find<CustomerFavoritesService>().toggle(bookId);
      nowFav ? favoriteIds.add(bookId) : favoriteIds.remove(bookId);
    } on ApiException catch (e) {
      AppSnack.err(e.message);
    }
  }
}