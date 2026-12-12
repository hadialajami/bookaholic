import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/category_model.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../data/admin_dummy_data.dart';

class AdminCategoriesController extends GetxController {
  final RxList<CategoryModel> items = <CategoryModel>[].obs;
  final RxBool isLoading = false.obs;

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
    // TODO: استبدال البيانات الوهمية باستدعاء category_service
    await Future.delayed(const Duration(milliseconds: 300));
    items.assignAll(AdminDummyData.categories);
    isLoading.value = false;
  }

  /// تجهيز الحوار قبل ما ينفتح (فارغ للإضافة، معبّأ للتعديل)
  void prepareForm([CategoryModel? cat]) {
    editing = cat;
    arCtrl.text = cat?.arabicType ?? '';
    enCtrl.text = cat?.englishType ?? '';
    arError.value = null;
    enError.value = null;
  }

  void save() {
    arError.value = Validators.required(arCtrl.text);
    enError.value = Validators.required(enCtrl.text);
    if (arError.value != null || enError.value != null) return;

    final ar = arCtrl.text.trim();
    final en = enCtrl.text.trim();

    // منع التكرار (محلياً، والخادم كمان بيرجّع 422 إذا مكرر)
    final others = items.where((c) => c.id != editing?.id);
    if (others.any((c) => c.arabicType == ar)) {
      arError.value = AppStrings.categoryExists.tr;
      return;
    }
    if (others.any((c) => c.englishType.toLowerCase() == en.toLowerCase())) {
      enError.value = AppStrings.categoryExists.tr;
      return;
    }

    // TODO: استبدال بالتعديل المحلي باستدعاء category_service
    if (editing == null) {
      final nextId = items.isEmpty
          ? 1
          : items.map((c) => c.id).reduce((a, b) => a > b ? a : b) + 1;
      items.add(CategoryModel(
          id: nextId, arabicType: ar, englishType: en, booksCount: 0));
    } else {
      final i = items.indexWhere((c) => c.id == editing!.id);
      items[i] = CategoryModel(
        id: editing!.id,
        arabicType: ar,
        englishType: en,
        booksCount: editing!.booksCount,
      );
    }

    Get.back(); // سكّر الحوار
    AppSnack.ok(AppStrings.categorySaved.tr);
  }

  Future<void> delete(CategoryModel cat) async {
    // ما بنحذف تصنيف فيه كتب (الخادم بيرجّع 409)
    if ((cat.booksCount ?? 0) > 0) {
      AppSnack.err(AppStrings.categoryHasBooks.tr);
      return;
    }

    final ok = await AppDialog.confirm(
      title: AppStrings.deleteCategoryTitle.tr,
      text: AppStrings.deleteCategoryText.tr,
      okLabel: AppStrings.delete.tr,
      danger: true,
    );
    if (!ok) return;

    // TODO: استدعاء category_service
    items.removeWhere((c) => c.id == cat.id);
    AppSnack.ok(AppStrings.categoryDeleted.tr);
  }

  @override
  void onClose() {
    arCtrl.dispose();
    enCtrl.dispose();
    super.onClose();
  }
}