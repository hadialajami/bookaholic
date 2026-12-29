import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/models/notification_model.dart';
import '../../core/services/api_exception.dart';
import '../../core/services/api_service.dart';
import '../../core/services/storage_service.dart';
import '../../core/utils/snackbar_helper.dart';
import 'admin_shell_controller.dart';

class AdminNotificationsController extends GetxController {
  final RxList<NotificationModel> items = <NotificationModel>[].obs;
  ApiService get _api => Get.find<ApiService>();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    if (!Get.find<StorageService>().hasSession) return;
    try {
      final d = (await _api.get(ApiConstants.notifications)).data;
      final List list = d is List ? d : (d is Map ? d['data'] ?? [] : []);
      items.assignAll(list.map((e) =>
          NotificationModel.fromJson(Map<String, dynamic>.from(e as Map))));
      _syncBadge();
    } on ApiException catch (e) {
      AppSnack.err(e.message);
    }
  }

  Future<void> markRead(int id) async {
    final i = items.indexWhere((n) => n.id == id);
    if (i == -1 || items[i].isRead) return;
    try {
      await _api.patch(ApiConstants.notificationRead(id));
      items[i] = items[i].copyWith(isRead: true);
      _syncBadge();
    } on ApiException catch (e) {
      AppSnack.err(e.message);
    }
  }

  Future<void> markAllRead() async {
    for (final n in items.where((n) => !n.isRead).toList()) {
      await markRead(n.id);
    }
  }

  void _syncBadge() => Get.find<AdminShellController>().unreadCount.value =
      items.where((n) => !n.isRead).length;
}