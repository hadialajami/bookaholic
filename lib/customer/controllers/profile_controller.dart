import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/customer/controllers/auth_controller.dart';
import 'package:bookaholic/customer/services/auth_service.dart';
import 'package:get/get.dart';
import '../../core/models/user_model.dart';
import '../../core/utils/snackbar_helper.dart';
import '../data/dummy_data.dart';


class AccountController extends GetxController {
  final CustomerAuthService _service = Get.find<CustomerAuthService>();

  final user = Rxn<UserModel>();
  final loading = false.obs;
  final saving = false.obs;
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load({bool silent = false}) async {
    if (kUseDummyData) {
      user.value ??= UserModel.fromJson({
        'id': 1,
        'fullName': 'نبال',
        'phoneNu': '0988888888',
        'role': 'customer',
        'address': 'دمشق',
      });
      return;
    }

    if (!silent) loading.value = true;
    error.value = null;
    try {
      user.value = await _service.fetchProfile();
    } on ApiException catch (e) {
      if (!silent || user.value == null) error.value = e.message;
    } finally {
      loading.value = false;
    }
  }

  /// يرجّع true إذا نجح الحفظ (ليسكّر الـ sheet)
  Future<bool> save({required String fullName, required String address}) async {
    if (kUseDummyData) {
      user.value = user.value?.copyWith(fullName: fullName, address: address);
      return true;
    }

    saving.value = true;
    try {
      user.value =
          await _service.updateProfile(fullName: fullName, address: address);
      return true;
    } on ApiException catch (e) {
      AppSnack.info(e.fieldError('fullName') ?? e.message);
      return false;
    } finally {
      saving.value = false;
    }
  }

  void logout() => Get.find<AuthController>().logout();
}