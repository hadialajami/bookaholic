import 'package:get/get.dart';
import '../../core/constants/app_enums.dart';
import '../data/admin_dummy_data.dart';
import '../models/admin_notification_model.dart';
import 'admin_shell_controller.dart';

class AdminNotificationsController extends GetxController {
  final RxList<AdminNotificationModel> items = <AdminNotificationModel>[].obs;

  int get unread => items.where((n) => !n.isRead).length;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    // TODO: استدعاء admin_notification_service لما يجهز المسار.
    // هلأ منولّد الإشعارات من البيانات الوهمية.
    var id = 1;
    final list = <AdminNotificationModel>[
      for (final o in AdminDummyData.orders
          .where((o) => o.status == OrderStatus.preparing)
          .take(3))
        AdminNotificationModel(
          id: id++,
          type: AdminNotificationType.newOrder,
          orderId: o.id,
          borrower: o.userName,
          booksCount: o.items.length,
        ),
      for (final b in AdminDummyData.books.where((b) => b.quantity == 0))
        AdminNotificationModel(
          id: id++,
          type: AdminNotificationType.outOfStock,
          bookTitle: b.title,
        ),
      for (final o in AdminDummyData.orders
          .where((o) => o.status == OrderStatus.sent))
        AdminNotificationModel(
          id: id++,
          type: AdminNotificationType.returnReminder,
          orderId: o.id,
          date: o.nearestReturn,
        ),
    ];

    items.assignAll(list);
    _syncBadge();
  }

  void markRead(int id) {
    final i = items.indexWhere((n) => n.id == id);
    if (i == -1 || items[i].isRead) return;
    items[i] = items[i].copyWith(isRead: true);
    _syncBadge();
  }

  void markAllRead() {
    items.assignAll(items.map((n) => n.copyWith(isRead: true)).toList());
    _syncBadge();
  }

  /// شارة الجرس بالشريط العلوي
  void _syncBadge() {
    if (Get.isRegistered<AdminShellController>()) {
      Get.find<AdminShellController>().unreadCount.value = unread;
    }
  }
}