import 'package:bookaholic/customer/controllers/cart_controller.dart';
import 'package:bookaholic/customer/controllers/favorites_controller.dart';
import 'package:bookaholic/customer/controllers/orders_controller.dart';
import 'package:bookaholic/customer/controllers/profile_controller.dart';
import 'package:bookaholic/customer/services/auth_service.dart';
import 'package:bookaholic/customer/services/book_service.dart';
import 'package:bookaholic/customer/services/category_service.dart';
import 'package:bookaholic/customer/services/favorite_service.dart';
import 'package:bookaholic/customer/services/order_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'core/constants/app_routes.dart';
import 'core/localization/app_translations.dart';
import 'core/localization/locale_controller.dart';
import 'core/services/api_service.dart';
import 'core/services/dio_client.dart';
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'customer/controllers/auth_controller.dart';
import 'customer/routes/customer_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1) التخزين أولاً (بيعمل GetStorage.init داخلياً)
  await Get.putAsync(() => StorageService().init(), permanent: true);

  // 2) الاتصال بالباك (DioClient قبل ApiService)
  Get.put(DioClient().init(), permanent: true);
  Get.put(ApiService(), permanent: true);
Get.put(CustomerOrderService());
  // 3) اللغة
  Get.put(LocaleController(), permanent: true);

  // 4) خدمات الزبون
  Get.put(CustomerAuthService(), permanent: true);
  Get.put(CustomerBookService(), permanent: true);
  // 5) الـ controller: بينعمل أول ما أي شاشة تستدعيه بـ Get.find
  Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
  Get.put(CustomerCategoryService(), permanent: true);
  Get.put(CustomerFavoritesService(), permanent: true);
  Get.lazyPut<FavoritesController>(() => FavoritesController(), fenix: true);
  Get.lazyPut<CartController>(() => CartController(), fenix: true);
  Get.lazyPut(() => AccountController(), fenix: true);
  Get.lazyPut(() => CartController(), fenix: true);
  Get.lazyPut(() => OrdersController(), fenix: true);
  runApp(const CustomerApp());
}

class CustomerApp extends StatelessWidget {
  const CustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bookaholic',
      theme: AppTheme.light,
      translations: AppTranslations(),
      locale: LocaleController.savedLocale,
      fallbackLocale: const Locale('ar'),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('ar'), Locale('en')],
      initialRoute: AppRoutes.splash,
      getPages: CustomerPages.pages,
    );
  }
}
