// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:get/get.dart';
// import 'admin/routes/admin_pages.dart';
// import 'core/constants/app_routes.dart';
// import 'core/localization/app_translations.dart';
// import 'core/localization/locale_controller.dart';
// import 'core/services/api_service.dart';
// import 'core/services/dio_client.dart';
// import 'admin/services/admin_auth_service.dart';
// import 'core/services/storage_service.dart';
// import 'core/theme/app_theme.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   final storage = await Get.putAsync(() => StorageService().init());

//   // الترتيب مهم: ApiService يحتاج DioClient
//   Get.put(DioClient().init(), permanent: true);
//   Get.put(ApiService(), permanent: true);
//   Get.put(AdminAuthService(), permanent: true);

//   // تسجيل LocaleController بعد StorageService لأنه يعتمد عليه
//   if (!Get.isRegistered<LocaleController>()) {
//     Get.put<LocaleController>(LocaleController(), permanent: true);
//   }

//   const preview = kDebugMode && bool.fromEnvironment('PREVIEW');
//   final isOwner =
//       preview || (storage.hasSession && (storage.user?.isOwner ?? false));

//   runApp(
//     AdminApp(
//       initialRoute:
//           isOwner ? AppRoutes.adminDashboard : AppRoutes.adminLogin,
//     ),
//   );
// }

// class AdminApp extends StatelessWidget {
//   final String initialRoute;
//   const AdminApp({super.key, required this.initialRoute});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Bookaholic Admin',
//       theme: AppTheme.light,
//       translations: AppTranslations(),
//       locale: LocaleController.savedLocale,
//       fallbackLocale: const Locale('ar'),
//       localizationsDelegates: const [
//         GlobalMaterialLocalizations.delegate,
//         GlobalWidgetsLocalizations.delegate,
//         GlobalCupertinoLocalizations.delegate,
//       ],
//       supportedLocales: const [Locale('ar'), Locale('en')],
//       initialRoute: initialRoute,
//       getPages: AdminPages.pages,
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'admin/routes/admin_pages.dart';
import 'admin/services/admin_auth_service.dart';
import 'core/constants/app_routes.dart';
import 'core/localization/app_translations.dart';
import 'core/localization/locale_controller.dart';
import 'core/services/api_service.dart';
import 'core/services/dio_client.dart';
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => StorageService().init());


  // الترتيب مهم: ApiService يحتاج DioClient
  Get.put(DioClient().init(), permanent: true);
  Get.put(ApiService(), permanent: true);
  Get.put(AdminAuthService(), permanent: true);

  // تسجيل LocaleController بعد StorageService لأنه يعتمد عليه
  if (!Get.isRegistered<LocaleController>()) {
    Get.put<LocaleController>(LocaleController(), permanent: true);
  }

  runApp(const AdminApp(initialRoute: AppRoutes.adminLogin));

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