import 'package:bookaholic/admin/services/admin_category_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';
import '../../core/services/api_exception.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../services/book_service.dart';

class AdminBooksController extends GetxController {
  final BookService _service = BookService();
  final CategoryService _categoryService = CategoryService();

  // ===== القائمة =====
  final RxList<BookModel> all = <BookModel>[].obs;
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxnInt categoryFilter = RxnInt(); // null = الكل
  final RxString query = ''.obs;
  final TextEditingController searchCtrl = TextEditingController();

  // ===== نموذج الإضافة / التعديل =====
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController authorCtrl = TextEditingController();
  final TextEditingController qtyCtrl = TextEditingController();
  final TextEditingController priceCtrl = TextEditingController();
  final TextEditingController descCtrl = TextEditingController();
  final RxnInt formCategoryId = RxnInt();
  final RxMap<String, String> errors = <String, String>{}.obs;
  final RxBool isSaving = false.obs;

  /// null = إضافة كتاب جديد، غير ذلك = تعديل
  BookModel? editing;

  /// الفلترة بالاسم أو المؤلف أو التصنيف + شريحة التصنيف (محلياً)
  List<BookModel> get filtered {
    final q = query.value.trim().toLowerCase();
    return all.where((b) {
      final okCategory =
          categoryFilter.value == null || b.categoryId == categoryFilter.value;
      final okQuery = q.isEmpty ||
          b.title.toLowerCase().contains(q) ||
          b.author.toLowerCase().contains(q) ||
          b.categoryName.toLowerCase().contains(q);
      return okCategory && okQuery;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    try {
      final books = await _service.getAll();
      final cats = await _categoryService.getAll();
      all.assignAll(books);
      categories.assignAll(cats);
    } on ApiException catch (e) {
      AppSnack.err(e.message);
    } finally {
      isLoading.value = false;
    }
  }

  // ===== النموذج =====

  /// تجهيز الحوار قبل ما ينفتح (فارغ للإضافة، معبّأ للتعديل)
  void prepareForm([BookModel? book]) {
    editing = book;
    nameCtrl.text = book?.title ?? '';
    authorCtrl.text = book?.author ?? '';
    qtyCtrl.text = book == null ? '1' : '${book.quantity}';
    priceCtrl.text = book == null ? '' : '${book.price}';
    descCtrl.text = book?.description ?? '';
    formCategoryId.value = book?.categoryId;
    errors.clear();
  }

  void clearError(String key) => errors.remove(key);

  void selectCategory(int id) {
    formCategoryId.value = id;
    errors.remove('category');
  }

  bool _validate() {
    final e = <String, String>{};
    void add(String key, String? msg) {
      if (msg != null) e[key] = msg;
    }

    add('name',
        Validators.required(nameCtrl.text, messageKey: AppStrings.bookNameRequired));
    add('author',
        Validators.required(authorCtrl.text, messageKey: AppStrings.authorRequired));
    if (formCategoryId.value == null) {
      e['category'] = AppStrings.categoryRequired.tr;
    }
    add('qty', Validators.positiveInt(qtyCtrl.text));
    add('price', Validators.positiveNumber(priceCtrl.text));
    add('desc',
        Validators.required(descCtrl.text, messageKey: AppStrings.descriptionRequired));

    errors.assignAll(e);
    return e.isEmpty;
  }

  // يحوّل الأرقام العربية (٠١٢) لأرقام عادية قبل التحويل لرقم
  String _digits(String s) {
    const ar = '٠١٢٣٤٥٦٧٨٩';
    var out = s.trim();
    for (var i = 0; i < ar.length; i++) {
      out = out.replaceAll(ar[i], '$i');
    }
    return out;
  }

  Future<void> save() async {
    if (isSaving.value) return;
    if (!_validate()) return;

    isSaving.value = true;
    try {
      final body = {
        'bookName': nameCtrl.text.trim(),
        'bookType': formCategoryId.value,
        'author': authorCtrl.text.trim(),
        'quantity': int.parse(_digits(qtyCtrl.text)),
        'price': double.parse(_digits(priceCtrl.text)),
        'details': descCtrl.text.trim(),
      };

      if (editing == null) {
        await _service.create(body);
      } else {
        await _service.update(editing!.id, body);
      }

      Get.back(); // سكّر الحوار
      AppSnack.ok(AppStrings.bookSaved.tr);
      await load();
    } on ApiException catch (e) {
      // أخطاء الحقول من الباك (422) تظهر تحت كل حقل
      const fields = {
        'bookName': 'name',
        'author': 'author',
        'bookType': 'category',
        'quantity': 'qty',
        'price': 'price',
        'details': 'desc',
      };
      final mapped = <String, String>{};
      fields.forEach((api, key) {
        final msg = e.fieldError(api);
        if (msg != null) mapped[key] = msg;
      });

      if (mapped.isEmpty) {
        AppSnack.err(e.message);
      } else {
        errors.assignAll(mapped);
      }
    } finally {
      isSaving.value = false;
    }
  }

  // ===== الحذف =====
  Future<void> delete(BookModel book) async {
    final ok = await AppDialog.confirm(
      title: AppStrings.deleteBookTitle.tr,
      text: AppStrings.deleteBookText.tr,
      okLabel: AppStrings.delete.tr,
      danger: true,
    );
    if (!ok) return;

    try {
      await _service.delete(book.id);
      all.removeWhere((b) => b.id == book.id);
      AppSnack.ok(AppStrings.bookDeleted.tr);
    } on ApiException catch (e) {
      // مثلاً الباك يرفض حذف كتاب مرتبط بطلبات
      AppSnack.err(e.message);
    }
  }

  @override
  void onClose() {
    searchCtrl.dispose();
    nameCtrl.dispose();
    authorCtrl.dispose();
    qtyCtrl.dispose();
    priceCtrl.dispose();
    descCtrl.dispose();
    super.onClose();
  }
}