import 'package:bookaholic/core/models/order_item_model.dart';
import 'package:bookaholic/core/models/order_model.dart';
import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/services/order_service.dart';
import 'package:get/get.dart';
import '../../core/constants/app_enums.dart';

import '../data/cart_item.dart';
import '../data/dummy_data.dart';


class OrdersController extends GetxController {
  final CustomerOrderService _service = Get.find<CustomerOrderService>();

  final orders = <OrderModel>[].obs;
  final loading = false.obs;
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();
    load();
  }


  Future<void> load({bool silent = false}) async {
    if (kUseDummyData) {
      if (orders.isEmpty) orders.assignAll(_dummyOrders());
      return;
    }

    if (!silent) loading.value = true;
    error.value = null;
    try {
      final list = await _service.fetchMyOrders();
      list.sort((a, b) => b.id.compareTo(a.id)); 
      orders.assignAll(list);
    } on ApiException catch (e) {
      if (!silent || orders.isEmpty) error.value = e.message;
    } finally {
      loading.value = false;
    }
  }


  List<OrderModel> _dummyOrders() {
    final books = DummyData.books;
    OrderItemModel item(int n, int bookIndex, int qty, int days) =>
        OrderItemModel(
          id: n,
          bookId: books[bookIndex].id,
          bookTitle: books[bookIndex].title,
          quantity: qty,
          dateReturn: DateTime.now().add(Duration(days: days)),
          price: books[bookIndex].price.toDouble(),
        );

    return [
      OrderModel(
        id: 2,
        userId: 2,
        userName: 'Test Customer',
        address: 'Damascus - Mazzeh',
        paymentInfo: 'cash on delivery',
        status: OrderStatus.preparing,
        paymentStatus: PaymentStatus.unpaid,
        createdAt: DateTime.now(),
        items: [item(1, 0, 1, 7), item(2, 1, 2, 10)],
      ),
      OrderModel(
        id: 1,
        userId: 2,
        userName: 'Test Customer',
        address: 'Damascus - Mazzeh',
        paymentInfo: 'cash on delivery',
        status: OrderStatus.delivered,
        paymentStatus: PaymentStatus.paid,
        createdAt: DateTime.now().subtract(const Duration(days: 9)),
        items: [item(3, 2, 1, 3)],
      ),
    ];
  }

  void addDummy(String address, List<CartItem> cartItems) {
    final nextId = (orders.isEmpty ? 0 : orders.first.id) + 1;

    orders.insert(
      0,
      OrderModel(
        id: nextId,
        userId: 2,
        userName: 'Test Customer',
        address: address,
        paymentInfo: 'cash on delivery',
        status: OrderStatus.preparing,
        paymentStatus: PaymentStatus.unpaid,
        createdAt: DateTime.now(),
        items: [
          for (var i = 0; i < cartItems.length; i++)
            OrderItemModel(
              id: i + 1,
              bookId: cartItems[i].book.id,
              bookTitle: cartItems[i].book.title,
              quantity: cartItems[i].quantity,
              dateReturn: cartItems[i].returnDate,
              price: cartItems[i].book.price.toDouble(),
            ),
        ],
      ),
    );
  }
}