import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/services/book_service.dart';
import 'package:get/get.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/book_model.dart';
import '../../core/utils/snackbar_helper.dart';
import '../data/dummy_data.dart';


class BookDetailsController extends GetxController {
  final Rx<BookModel> book;
  BookDetailsController(BookModel initial) : book = initial.obs;

  @override
  void onInit() {
    super.onInit();
    // نعرض الكتاب الممرَّر فوراً، ثم نحدّث الكمية من الباك بصمت
    if (!kUseDummyData) _refresh();
  }

  Future<void> _refresh() async {
    try {
      book.value =
          await Get.find<CustomerBookService>().fetchBook(book.value.id);
    } on ApiException catch (_) {
      // نبقي البيانات الحالية
    }
  }

  // TODO(ربط): السلة واختيار موعد الإرجاع، وطلب «أعلمني عند التوفر»
  void addToCart() => AppSnack.info(AppStrings.comingSoon.tr);
  void notifyMe() => AppSnack.info(AppStrings.comingSoon.tr);
}