import 'package:get/get.dart';
import '../../core/models/order_model.dart';
import '../data/admin_dummy_data.dart';
import '../models/borrower_model.dart';

class AdminCustomersController extends GetxController {
  final RxList<BorrowerModel> borrowers = <BorrowerModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    // TODO: استدعاء customer_service لما يجهز المسار.
    // هلأ منجمّع الطلبات الوهمية حسب اسم المستعير.
    await Future.delayed(const Duration(milliseconds: 300));

    final byName = <String, List<OrderModel>>{};
    for (final o in AdminDummyData.orders) {
      byName.putIfAbsent(o.userName ?? '-', () => []).add(o);
    }

    borrowers.assignAll(byName.entries.map((e) => BorrowerModel(
          name: e.key,
          phone: AdminDummyData.phones[e.key] ?? '-',
          orders: e.value,
        )));
    isLoading.value = false;
  }
}