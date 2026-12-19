import 'package:bookaholic/admin/services/admin_book_service.dart';
import 'package:bookaholic/admin/services/admin_category_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/category_model.dart';
import '../../core/services/api_exception.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../core/utils/validators.dart';

class AdminCategoriesController extends GetxController {
  final CategoryService _service = CategoryService();
  final BookService _bookService = BookService();

  final RxList<CategoryModel> items = <CategoryModel>[].obs;
  final RxBool isLoading = false.obs;
  bool _saving = false;

  // حقول الحوار
  final TextEditingController arCtrl = TextEditingController();
  final TextEditingController enCtrl = TextEditingController();
  final RxnString arError = RxnString();
  final RxnString enError = RxnString();

  /// null = إضافة تصنيف جديد، غير ذلك = تعديل
  CategoryModel? editing;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    try {
      final cats = await _service.getAll();
      final books = await _bookService.getAll();
      items.assignAll(CategoryService.withCounts(cats, books));
    } on ApiException catch (e) {
      AppSnack.err(e.message);
    } finally {
      isLoading.value = false;
    }
  }

  /// تجهيز الحوار قبل ما ينفتح (فارغ للإضافة، معبّأ للتعديل)
  void prepareForm([CategoryModel? cat]) {
    editing = cat;
    arCtrl.text = cat?.arabicType ?? '';
    enCtrl.text = cat?.englishType ?? '';
    arError.value = null;
    enError.value = null;
  }

  Future<void> save() async {
    if (_saving) return;

    arError.value = Validators.required(arCtrl.text);
    enError.value = Validators.required(enCtrl.text);
    if (arError.value != null || enError.value != null) return;

    final ar = arCtrl.text.trim();
    final en = enCtrl.text.trim();

    // منع التكرار محلياً (والباك كمان بيتحقق)
    final others = items.where((c) => c.id != editing?.id);
    if (others.any((c) => c.arabicType == ar)) {
      arError.value = AppStrings.categoryExists.tr;
      return;
    }
    if (others.any((c) => c.englishType.toLowerCase() == en.toLowerCase())) {
      enError.value = AppStrings.categoryExists.tr;
      return;
    }

    _saving = true;
    try {
      if (editing == null) {
        await _service.create(ar, en);
      } else {
        await _service.update(editing!.id, ar, en);
      }
      Get.back(); // سكّر الحوار
      AppSnack.ok(AppStrings.categorySaved.tr);
      await load();
    } on ApiException catch (e) {
      // أخطاء الحقول من الباك (422)
      arError.value = e.fieldError('ArabicType');
      enError.value = e.fieldError('EnglishType');
      if (arError.value == null && enError.value == null) {
        AppSnack.err(e.message);
      }
    } finally {
      _saving = false;
    }
  }

  @override
  void onClose() {
    arCtrl.dispose();
    enCtrl.dispose();
    super.onClose();
  }
}