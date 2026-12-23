import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/services/book_service.dart';
import 'package:bookaholic/customer/services/category_service.dart';
import 'package:get/get.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';
import '../../core/services/storage_service.dart';
import '../../core/utils/snackbar_helper.dart';
import '../data/dummy_data.dart';


class HomeController extends GetxController {
  final loading = true.obs;
  final errorMsg = RxnString();

  final categories = <CategoryModel>[].obs;
  final popular = <BookModel>[].obs;
  final featured = Rxn<BookModel>();

  // TODO(ربط): من NotificationsController لما نبنيه
  final hasUnread = false.obs;

  /// الاسم الأول للمستخدم المسجّل (أو «مستعير» إذا ما في اسم)
  String get userName {
    final full = Get.find<StorageService>().user?.fullName ?? '';
    final first = full.trim().split(' ').first;
    return first.isEmpty ? AppStrings.borrower.tr : first;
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
        await Future.delayed(const Duration(milliseconds: 400));
        _fill(DummyData.categories, DummyData.popular);
        hasUnread.value = true;
      } else {
        final cats = await Get.find<CustomerCategoryService>().fetchCategories();
        final books = await Get.find<CustomerBookService>().fetchBooks();
        // الباك لا يرجّع عدد الاستعارات، فنعرض الكتب بترتيبها مؤقتاً
        _fill(cats, books);
      }
    } on ApiException catch (e) {
      errorMsg.value = e.message;
    } finally {
      loading.value = false;
    }
  }

  void _fill(List<CategoryModel> cats, List<BookModel> books) {
    categories.assignAll(cats);
    popular.assignAll(books);

    // كتاب الأسبوع: أول كتاب متوفر، وإلا أول كتاب بالقائمة
    BookModel? pick;
    for (final b in books) {
      if (b.isAvailable) {
        pick = b;
        break;
      }
    }
    featured.value = pick ?? (books.isNotEmpty ? books.first : null);
  }

  void comingSoon() => AppSnack.info(AppStrings.comingSoon.tr);
}