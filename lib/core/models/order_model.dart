import '../constants/app_enums.dart';
import 'order_item_model.dart';

class OrderModel {
  final int id;
  final int userId;
  final String? userName;
  final String address;
  final String paymentInfo;
  final OrderStatus status;
  final PaymentStatus paymentStatus;
  final DateTime createdAt;
  final List<OrderItemModel> items;

  const OrderModel({
    required this.id,
    required this.userId,
     required this.userName,
    required this.address,
    required this.paymentInfo,
    required this.status,
    required this.paymentStatus,
    required this.createdAt,
    required this.items,
  });

  // مجموع الطلب = كمية × سعر لكل كتاب
  double get total =>
      items.fold(0, (sum, item) => sum + item.quantity * item.price);

  // أقرب موعد إرجاع
  DateTime? get nearestReturn {
    if (items.isEmpty) return null;
    return items
        .map((e) => e.dateReturn)
        .reduce((a, b) => a.isBefore(b) ? a : b);
  }

  // الأرشيف = الطلبات المستلمة
  bool get isArchived => status == OrderStatus.delivered;

  factory OrderModel.fromJson(Map<String, dynamic> j) {
    final user = j['user'];
    return OrderModel(
      id: int.parse(j['id'].toString()),
      userId: int.tryParse(
              (j['user_id'] ?? (user is Map ? user['id'] : 0)).toString()) ??
          0,
      userName: j['user_name']?.toString() ??
          (user is Map ? user['full_name']?.toString() : null),
      address: j['address']?.toString() ?? '',
      paymentInfo: j['payment_info']?.toString() ?? '',
      status: OrderStatus.fromString(j['status']?.toString() ?? ''),
      paymentStatus:
          PaymentStatus.fromString(j['payment_status']?.toString() ?? ''),
      createdAt: DateTime.parse(j['created_at'].toString()),
      items: ((j['items'] ?? []) as List)
          .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  OrderModel copyWith({OrderStatus? status, PaymentStatus? paymentStatus}) =>
      OrderModel(
        id: id,
        userId: userId,
        userName: userName,
        address: address,
        paymentInfo: paymentInfo,
        status: status ?? this.status,
        paymentStatus: paymentStatus ?? this.paymentStatus,
        createdAt: createdAt,
        items: items,
      );
}