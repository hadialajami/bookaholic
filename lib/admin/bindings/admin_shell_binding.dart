import 'package:get/get.dart';
import '../controllers/admin_categories_controller.dart';
import '../controllers/admin_notifications_controller.dart';
import '../controllers/admin_shell_controller.dart';
import '../controllers/books_controller.dart';
import '../controllers/customers_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/reports_controller.dart';
import '../controllers/requests_controller.dart';

class AdminShellBinding extends Bindings {
  @override
  void dependencies() {
    // الشل أول، وبعده الإشعارات لأنها بتحدّث شارة الجرس
    Get.put(AdminShellController());
    Get.put(AdminNotificationsController());

    Get.lazyPut(() => DashboardController());
    Get.lazyPut(() => AdminCategoriesController());
    Get.lazyPut(() => AdminBooksController());
    Get.lazyPut(() => AdminRequestsController());
    Get.lazyPut(() => AdminCustomersController());
    Get.lazyPut(() => AdminReportsController());
  }
}