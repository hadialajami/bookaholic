import 'package:get/get.dart';
import '../controllers/admin_auth_controller.dart';
import '../services/admin_auth_service.dart';

class AdminAuthBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AdminAuthService>()) {
      Get.lazyPut<AdminAuthService>(() => AdminAuthService(), fenix: true);
    }
    Get.lazyPut<AdminAuthController>(() => AdminAuthController());
  }
}