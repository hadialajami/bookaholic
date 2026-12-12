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
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // الخدمات اللي LangToggle والترجمة بيحتاجوها
  await Get.putAsync(() => StorageService().init());
  Get.put(LocaleController());

  // كنترولرات المدير (لاحقاً بتنتقل لـ Binding)
  Get.put(AdminShellController());
  Get.lazyPut(() => DashboardController());
  Get.lazyPut(() => AdminCategoriesController());

  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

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
      initialRoute: AppRoutes.adminLogin,
      getPages: AdminPages.pages,
    );
  }
}