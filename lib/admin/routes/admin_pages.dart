import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../controllers/admin_auth_controller.dart';
import '../views/admin_shell.dart';
import '../views/auth/admin_login_view.dart';
import 'admin_middleware.dart';

class AdminPages {
  AdminPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.adminLogin,
      page: () => const AdminLoginView(),
      binding: BindingsBuilder(
        () => Get.lazyPut(() => AdminAuthController()),
      ),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const AdminShell(),
      middlewares: [AdminMiddleware()],
      transition: Transition.fadeIn,
    ),
  ];
}