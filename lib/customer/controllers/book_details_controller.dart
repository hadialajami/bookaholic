import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/controllers/cart_controller.dart';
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
    
    if (!kUseDummyData) _refresh();
  }

  Future<void> _refresh() async {
    try {
      book.value =
          await Get.find<CustomerBookService>().fetchBook(book.value.id);
    } on ApiException catch (_) {
     
    }
  }
void addToCart() {
  final b = book.value; 
  if (b == null) return;
  Get.find<CartController>().add(b);
}


  void notifyMe() => AppSnack.info(AppStrings.comingSoon.tr);
}