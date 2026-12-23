import 'package:get/get.dart';
import '../../core/constants/app_enums.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/order_model.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../data/admin_dummy_data.dart';
import 'admin_shell_controller.dart';

class AdminRequestsController extends GetxController {
  final RxList<OrderModel> orders = <OrderModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;

  /// all | preparing | sent | delivered | unpaid | paid
  final RxString filter = 'all'.obs;

  /// رقم الطلب المفتوح بالقائمة الجانبية
  final RxnInt selectedId = RxnInt();

  List<OrderModel> get visible {
    return orders.where((o) {
      switch (filter.value) {
        case 'preparing':
          return o.status == OrderStatus.preparing;
        case 'sent':
          return o.status == OrderStatus.sent;
        case 'delivered':
          return o.status == OrderStatus.delivered;
        case 'unpaid':
          return o.paymentStatus == PaymentStatus.unpaid;
        case 'paid':
          return o.paymentStatus == PaymentStatus.paid;
        default:
          return true;
      }
    }).toList();
  }

  OrderModel? get selected {
    final id = selectedId.value;
    if (id == null) return null;
    final i = orders.indexWhere((o) => o.id == id);
    return i == -1 ? null : orders[i];
  }

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    // TODO: استبدال البيانات الوهمية باستدعاء order_service لما يجهز المسار
    await Future.delayed(const Duration(milliseconds: 300));
    orders.assignAll(AdminDummyData.orders);
    _syncBadge();
    isLoading.value = false;
  }

  void select(OrderModel o) => selectedId.value = o.id;

  /// شارة "طلبات الاستعارة" بالشريط الجانبي = عدد الطلبات قيد التحضير
  void _syncBadge() {
    if (Get.isRegistered<AdminShellController>()) {
      Get.find<AdminShellController>().pendingCount.value =
          orders.where((o) => o.status == OrderStatus.preparing).length;
    }
  }

  void _replace(OrderModel updated) {
    final i = orders.indexWhere((o) => o.id == updated.id);
    if (i != -1) orders[i] = updated;
    _syncBadge();
  }

  // ===== تغيير حالة الطلب =====
  Future<void> changeStatus(OrderModel order, OrderStatus to) async {
    if (isSaving.value) return;
    // الانتقال للأمام بخطوة وحدة فقط
    if (to.index != order.status.index + 1) return;

    final toSent = to == OrderStatus.sent;
    final params = {
      'id': '${order.id}',
      'from': order.status.label,
      'to': to.label,
    };

    final ok = await AppDialog.confirm(
      title: AppStrings.confirmStatusTitle.tr,
      text: (toSent
              ? AppStrings.confirmStatusStockText
              : AppStrings.confirmStatusText)
          .trParams(params),
      okLabel: AppStrings.confirmChange.tr,
    );
    if (!ok) return;

    isSaving.value = true;
    try {
      // TODO: استدعاء order_service. الباك هو اللي بيخصم المخزون مرة وحدة
      await Future.delayed(const Duration(milliseconds: 300));
      _replace(order.copyWith(status: to));
      AppSnack.ok((toSent
              ? AppStrings.statusChangedStock
              : AppStrings.statusChanged)
          .trParams(params));
    } finally {
      isSaving.value = false;
    }
  }

  // ===== تأكيد استلام المبلغ =====
  Future<void> markPaid(OrderModel order) async {
    if (isSaving.value || order.paymentStatus == PaymentStatus.paid) return;

    final ok = await AppDialog.confirm(
      title: AppStrings.paymentTitle.tr,
      text: AppStrings.paymentConfirmText.trParams({'id': '${order.id}'}),
      okLabel: AppStrings.confirmChange.tr,
    );
    if (!ok) return;

    isSaving.value = true;
    try {
      // TODO: استدعاء order_service
      await Future.delayed(const Duration(milliseconds: 300));
      _replace(order.copyWith(paymentStatus: PaymentStatus.paid));
      AppSnack.ok(AppStrings.paymentChanged.trParams({'id': '${order.id}'}));
    } finally {
      isSaving.value = false;
    }
  }
}