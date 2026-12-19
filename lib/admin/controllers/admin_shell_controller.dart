import 'package:bookaholic/admin/services/admin_auth_service.dart';
import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/confirm_dialog.dart';

class AdminShellController extends GetxController {
  final RxInt index = 0.obs; // الصفحة المفتوحة
  final RxInt pendingCount = 0.obs; // شارة "طلبات الاستعارة"، لاحقاً من الخادم
  final RxInt unreadCount = 0.obs; // شارة الجرس، لاحقاً من الخادم

  void go(int i) => index.value = i;

  Future<void> logout() async {
    final ok = await AppDialog.confirm(
      title: AppStrings.logoutConfirmTitle.tr,
      text: AppStrings.logoutConfirmText.tr,
      okLabel: AppStrings.logout.tr,
      danger: true,
    );
    if (!ok) return;

    await Get.find<AdminAuthService>().logout();
    Get.offAllNamed(AppRoutes.adminLogin);
  }
}