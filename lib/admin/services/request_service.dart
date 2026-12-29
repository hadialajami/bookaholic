import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/models/order_model.dart';
import '../../core/services/api_service.dart';

class RequestService {
  ApiService get _api => Get.find<ApiService>();

  Future<List<OrderModel>> getAll() async {
    final d = (await _api.get(ApiConstants.adminOrders)).data;
    final List items = d is List ? d : (d is Map ? d['data'] ?? [] : []);
    return items
        .map((e) => OrderModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList()
      ..sort((a, b) => b.id.compareTo(a.id));
  }

  Future<void> setStatus(int id, String status) async {
    await _api.patch(ApiConstants.adminOrderStatus(id),
        body: {'status': status});
  }

  Future<void> setPayment(int id, String status) async {
    await _api.patch(ApiConstants.adminOrderPayment(id),
        body: {'payment_status': status});
  }
}