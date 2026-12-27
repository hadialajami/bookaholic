import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/services/book_service.dart';
import 'package:bookaholic/customer/services/category_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../core/constants/app_routes.dart';
import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';
import '../../core/utils/debouncer.dart';
import '../data/dummy_data.dart';


/// (اسمه BookSearchController لأن SearchController موجود بفلاتر نفسه)
class BookSearchController extends GetxController {
  static const _recentKey = 'recent_searches';

  final textController = TextEditingController();
  final _debouncer = Debouncer(delay: const Duration(milliseconds: 350));

  final query = ''.obs;
  final loading = false.obs;
  final errorMsg = RxnString();
  final results = <BookModel>[].obs;
  final categories = <CategoryModel>[].obs;
  final selectedCategoryId = 0.obs; // 0 = الكل
  final recent = <String>[].obs;

  bool get hasQuery => query.value.trim().isNotEmpty;

  List<BookModel> get filtered => selectedCategoryId.value == 0
      ? results.toList()
      : results.where((b) => b.categoryId == selectedCategoryId.value).toList();

  @override
  void onInit() {
    super.onInit();
    final saved = GetStorage().read<List>(_recentKey);
    if (saved != null) recent.assignAll(saved.map((e) => e.toString()));
    _loadCategories();
  }

  @override
  void onClose() {
    _debouncer.dispose();
    textController.dispose();
    super.onClose();
  }

  Future<void> _loadCategories() async {
    try {
      categories.assignAll(kUseDummyData
          ? DummyData.categories
          : await Get.find<CustomerCategoryService>().fetchCategories());
    } on ApiException catch (_) {
      // التصنيفات اختيارية هون، لا نعرض خطأ
    }
  }

  void onChanged(String v) {
    query.value = v;
    selectedCategoryId.value = 0;
    _debouncer.run(() => _search(v.trim()));
  }

  void onSubmit(String v) => _saveRecent(v.trim());

  void useRecent(String text) {
    textController.text = text;
    onChanged(text);
  }

  void clear() {
    textController.clear();
    query.value = '';
    results.clear();
    errorMsg.value = null;
    loading.value = false;
  }

  void retry() => _search(query.value.trim());

  void openBook(BookModel book) {
    _saveRecent(query.value.trim());
    Get.toNamed(AppRoutes.bookDetails, arguments: book);
  }

  Future<void> _search(String q) async {
    if (q.isEmpty) {
      results.clear();
      loading.value = false;
      return;
    }
    loading.value = true;
    errorMsg.value = null;
    try {
      List<BookModel> found;
      if (kUseDummyData) {
        await Future.delayed(const Duration(milliseconds: 250));
        final low = q.toLowerCase();
        found = DummyData.books
            .where((b) =>
                b.title.toLowerCase().contains(low) ||
                b.author.toLowerCase().contains(low) ||
                b.categoryName.toLowerCase().contains(low))
            .toList();
      } else {
        found = await Get.find<CustomerBookService>().search(q);
      }
      // تجاهل نتيجة قديمة إذا تغيّر النص أثناء الانتظار
      if (q != query.value.trim()) return;
      results.assignAll(found);
    }  on ApiException catch (e) {
  if (q == query.value.trim()) {
    errorMsg.value = e.message;
  }
} finally {
  if (q == query.value.trim()) {
    loading.value = false;
  }
}
  }

  void _saveRecent(String q) {
    if (q.isEmpty) return;
    recent.remove(q);
    recent.insert(0, q);
    if (recent.length > 8) recent.removeRange(8, recent.length);
    GetStorage().write(_recentKey, recent.toList());
  }
}