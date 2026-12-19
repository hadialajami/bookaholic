import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../views/auth/login_view.dart';
import '../views/auth/register_view.dart';
import '../views/splash/splash_view.dart';

class CustomerPages {
  CustomerPages._();

  static final List<GetPage> pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashView()),
    GetPage(name: AppRoutes.login, page: () => const LoginView()),
    GetPage(name: AppRoutes.register, page: () => const RegisterView()),
    // GetPage(name: AppRoutes.otp, page: () => const OtpView()),
    // الصفحات الباقية (home وغيرها) تنضاف هون لما نبنيها
  ];
}