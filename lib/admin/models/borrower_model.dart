import '../../core/constants/app_enums.dart';
import '../../core/models/order_model.dart';

class BorrowerModel {
  final String name;
  final String phone;
  final List<OrderModel> orders; // الأحدث أول

  const BorrowerModel({
    required this.name,
    required this.phone,
    required this.orders,
  });

  int get totalOrders => orders.length;

  int get currentOrders =>
      orders.where((o) => o.status != OrderStatus.delivered).length;

  /// الكتب اللي رجعت = كميات الطلبات المستلمة
  int get returnedBooks => orders
      .where((o) => o.status == OrderStatus.delivered)
      .fold<int>(0, (s, o) => s + o.items.fold<int>(0, (a, i) => a + i.quantity));

  String get initial => name.trim().isEmpty ? '?' : name.trim()[0];
}