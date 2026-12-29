import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/models/order_model.dart';
import '../../core/services/api_service.dart';
import '../data/cart_item.dart';

class CustomerOrderService {
  final ApiService _api = Get.find<ApiService>();

  Future<OrderModel> createOrder({
    required String address,
    required String paymentInfo,
    required List<CartItem> items,
  }) async {
    final res = await _api.post(ApiConstants.orders, body: {
      'address': address,
      'payment_info': paymentInfo,
      'items': [
        for (final i in items)
          {
            'book_id': i.book.id,
            'quantity': i.quantity,
            'return_date': i.returnDateText,
          }
      ],
    });
    return OrderModel.fromJson(res.map);
  }

  Future<List<OrderModel>> fetchMyOrders() async {
    final res = await _api.get(ApiConstants.myOrders);
    return res.list
        .map((e) => OrderModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}