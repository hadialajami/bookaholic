import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/controllers/orders_controller.dart';
import 'package:bookaholic/customer/services/order_service.dart';
import 'package:get/get.dart';
import '../../core/models/book_model.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/snackbar_helper.dart';
import '../data/cart_item.dart';
import '../data/dummy_data.dart';
import 'shell_controller.dart';

class CartController extends GetxController {
  final CustomerOrderService _service = Get.find<CustomerOrderService>();

  static const String paymentInfo = 'cash on delivery';

  final items = <CartItem>[].obs;
  final count = 0.obs; 
  final sending = false.obs;
  final addressError = RxnString();

  DateTime get _today {
    final t = DateTime.now();
    return DateTime(t.year, t.month, t.day);
  }

  @override
  void onInit() {
    super.onInit();
    ever(items, (_) => count.value = items.fold(0, (s, i) => s + i.quantity));

    if (kUseDummyData) {
      for (final b in DummyData.books.where((b) => b.isAvailable).take(2)) {
        items.add(CartItem(
            book: b,
            returnDate: _today.add(Duration(days: b.maxDays))));
      }
    }
  }

  void add(BookModel book) {
    if (!book.isAvailable) {
      AppSnack.info(AppStrings.cartUnavailable.tr);
      return;
    }
    final i = items.indexWhere((x) => x.book.id == book.id);
    if (i == -1) {
      items.add(CartItem(
          book: book, returnDate: _today.add(Duration(days: book.maxDays))));
    } else {
      if (items[i].quantity >= book.quantity) {
        AppSnack.info(AppStrings.cartMaxQty.tr);
        return;
      }
      items[i].quantity++;
      items.refresh();
    }
    AppSnack.info(AppStrings.cartAdded.tr);
  }

  void increase(int i) {
    if (items[i].quantity >= items[i].book.quantity) {
      AppSnack.info(AppStrings.cartMaxQty.tr);
      return;
    }
    items[i].quantity++;
    items.refresh();
  }

  void decrease(int i) {
    if (items[i].quantity <= 1) return;
    items[i].quantity--;
    items.refresh();
  }

  void remove(int i) => items.removeAt(i);

  void setReturnDate(int i, DateTime date) {
    items[i].returnDate = date;
    items.refresh();
  }

  Future<void> checkout(String address) async {
    if (items.isEmpty || sending.value) return;

    if (address.trim().isEmpty) {
      addressError.value = AppStrings.cartAddressRequired.tr;
      return;
    }
    addressError.value = null;

    sending.value = true;
    try {
      if (kUseDummyData) {
        if (Get.isRegistered<OrdersController>()) {
          Get.find<OrdersController>().addDummy(address.trim(), items.toList());
        }
      } else {
        await _service.createOrder(
          address: address.trim(),
          paymentInfo: paymentInfo,
          items: items.toList(),
        );
      }
      items.clear();
      items.clear();

      Get.back(); 
      if (Get.isRegistered<ShellController>()) {
        Get.find<ShellController>().index.value = 3; 
      }
      AppSnack.info(AppStrings.cartOrderDone.tr);
    } on ApiException catch (e) {
   
      AppSnack.info(e.message);
    } finally {
      sending.value = false;
    }
  }
}