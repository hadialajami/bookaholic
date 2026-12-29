import 'package:bookaholic/admin/services/admin_auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'admin/controllers/admin_categories_controller.dart';
import 'admin/controllers/admin_shell_controller.dart';
import 'admin/controllers/dashboard_controller.dart';
import 'admin/routes/admin_pages.dart';
import 'core/constants/app_routes.dart';
import 'core/localization/app_translations.dart';
import 'core/localization/locale_controller.dart';
import 'core/services/api_service.dart';
import 'core/services/dio_client.dart';
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'admin/controllers/books_controller.dart';
import 'admin/controllers/requests_controller.dart';
import 'admin/controllers/admin_notifications_controller.dart';
import 'admin/controllers/customers_controller.dart';
import 'admin/controllers/reports_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // الخدمات المشتركة: الترتيب مهم (ApiService بيحتاج DioClient)
  final storage = await Get.putAsync(() => StorageService().init());
Get.put(DioClient().init());
  Get.put(ApiService());
  Get.put(AdminAuthService());
  Get.put(LocaleController());
    // كنترولرات المدير (لاحقاً بتنتقل لـ Binding)
  Get.put(AdminShellController());
  // الإشعارات بعد الشل، لأنو بيحدّث شارة الجرس
  Get.put(AdminNotificationsController());
  Get.lazyPut(() => DashboardController());
  Get.lazyPut(() => AdminCategoriesController());
  Get.lazyPut(() => AdminBooksController());
  Get.lazyPut(() => AdminRequestsController());
  Get.lazyPut(() => AdminCustomersController());
  Get.lazyPut(() => AdminReportsController());
  // وضع المعاينة بدون سيرفر: --dart-define=PREVIEW=true

  // وضع المعاينة بدون سيرفر: --dart-define=PREVIEW=true
  const preview = bool.fromEnvironment('PREVIEW');
  final isOwner = storage.hasSession && (storage.user?.isOwner ?? false);
  runApp(
    AdminApp(
      initialRoute: (isOwner || preview)
          ? AppRoutes.adminDashboard
          : AppRoutes.adminLogin,
    ),
  );
}

class AdminApp extends StatelessWidget {
  final String initialRoute;
  const AdminApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bookaholic Admin',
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
      initialRoute: initialRoute,
      getPages: AdminPages.pages,
    );
  }
}
