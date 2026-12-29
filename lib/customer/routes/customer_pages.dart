import 'package:bookaholic/customer/views/auth/otp_view.dart';
import 'package:bookaholic/customer/views/book/book_details_view.dart';
import 'package:bookaholic/customer/views/cart/cart_view.dart';
import 'package:bookaholic/customer/views/categories/category_books_view.dart';
import 'package:bookaholic/customer/views/main_shell.dart';
import 'package:bookaholic/customer/views/search/search_view.dart';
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

        GetPage(name: AppRoutes.otp, page: () => const OtpView()),
    GetPage(name: AppRoutes.home, page: () => const MainShellView()),
    // الصفحات الباقية (home وغيرها) تنضاف هون لما نبنيها
    GetPage(name: AppRoutes.categoryBooks, page: () => const CategoryBooksView()),
    GetPage(name: AppRoutes.search, page: () => const SearchView()),
    GetPage(name: AppRoutes.bookDetails, page: () => const BookDetailsView()),
   GetPage(name: AppRoutes.cart, page: () => const CartView()),
  ];
}