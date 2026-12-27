import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/services/book_service.dart';
import 'package:bookaholic/customer/services/category_service.dart';
import 'package:get/get.dart';
import '../../core/models/category_model.dart';
import '../data/dummy_data.dart';


class CategoriesController extends GetxController {
  final loading = true.obs;
  final errorMsg = RxnString();
  final categories = <CategoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load({bool silent = false}) async {
    if (!silent) loading.value = true;
    errorMsg.value = null;
    try {
      if (kUseDummyData) {
        if (!silent) await Future.delayed(const Duration(milliseconds: 300));
        categories.assignAll(DummyData.categories);
      } else {
        final cats = await Get.find<CustomerCategoryService>().fetchCategories();
        final books = await Get.find<CustomerBookService>().fetchBooks();
        final counts = <int, int>{};
        for (final b in books) {
          if (b.isAvailable) {
            counts[b.categoryId] = (counts[b.categoryId] ?? 0) + 1;
          }
        }
        categories.assignAll(
            cats.map((c) => c.copyWith(booksCount: counts[c.id] ?? 0)));
      }
    } on ApiException catch (e) {
      if (!silent) errorMsg.value = e.message; // بالتحديث الصامت نبقي البيانات القديمة
    } finally {
      loading.value = false;
    }
  }
}