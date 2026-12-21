import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/services/category_service.dart';
import 'package:get/get.dart';
import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';
import '../data/dummy_data.dart';


enum CategorySort { newest, name, price }

class CategoryBooksController extends GetxController {
  final CategoryModel category;
  CategoryBooksController(this.category);

  final loading = true.obs;
  final errorMsg = RxnString();
  final _all = <BookModel>[].obs;
  final query = ''.obs;
  final sort = CategorySort.newest.obs;

  int get total => _all.length;

  /// القائمة المعروضة: بحث محلي ثم ترتيب
  List<BookModel> get visible {
    final q = query.value.trim().toLowerCase();
    final list = _all.where((b) {
      if (q.isEmpty) return true;
      return b.title.toLowerCase().contains(q) ||
          b.author.toLowerCase().contains(q);
    }).toList();

    switch (sort.value) {
      case CategorySort.newest: // الباك ما يرجّع تاريخ، فالأحدث = الأكبر رقماً
        list.sort((a, b) => b.id.compareTo(a.id));
        break;
      case CategorySort.name:
        list.sort(
            (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
        break;
      case CategorySort.price:
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
    }
    return list;
  }

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    errorMsg.value = null;
    try {
      if (kUseDummyData) {
        await Future.delayed(const Duration(milliseconds: 300));
        // الباك يرجّع المتوفرة فقط (الكمية > 0)
        _all.assignAll(DummyData.books
            .where((b) => b.categoryId == category.id && b.isAvailable));
      } else {
        _all.assignAll(await Get.find<CustomerCategoryService>()
            .fetchBooksByCategory(category.id));
      }
    } on ApiException catch (e) {
      errorMsg.value = e.message;
    } finally {
      loading.value = false;
    }
  }
}