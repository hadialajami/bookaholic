import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../bindings/admin_auth_binding.dart';
import '../bindings/admin_shell_binding.dart';
import '../views/admin_shell.dart';
import '../views/auth/admin_login_view.dart';
import 'admin_middleware.dart';

class AdminPages {
  AdminPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.adminLogin,
      page: () => const AdminLoginView(),
      binding: AdminAuthBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const AdminShell(),
      binding: AdminShellBinding(),
      middlewares: [AdminMiddleware()],
      transition: Transition.fadeIn,
    ),
  ];
}