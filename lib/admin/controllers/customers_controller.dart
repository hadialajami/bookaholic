import 'package:get/get.dart';
import '../../core/models/order_model.dart';
import '../../core/services/api_exception.dart';
import '../../core/utils/snackbar_helper.dart';
import '../models/borrower_model.dart';
import '../services/request_service.dart';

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
    try {
      final byUser = <int, List<OrderModel>>{};
      for (final o in await RequestService().getAll()) {
        byUser.putIfAbsent(o.userId, () => []).add(o);
      }
      borrowers.assignAll(byUser.values.map((list) => BorrowerModel(
            name: list.first.userName ?? '-',
            phone: list.first.userPhone ?? '-',
            orders: list,
          )));
    } on ApiException catch (e) {
      AppSnack.err(e.message);
    } finally {
      isLoading.value = false;
    }
  }
}