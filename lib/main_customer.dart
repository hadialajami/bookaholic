import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'core/constants/app_routes.dart';
import 'core/localization/app_translations.dart';
import 'core/localization/locale_controller.dart';
import 'core/theme/app_theme.dart';
import 'customer/routes/customer_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // الـ splash بيقرأ التوكن منه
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

      // الترجمة واللغة المحفوظة (عربي افتراضي)
      translations: AppTranslations(),
      locale: LocaleController.savedLocale,
      fallbackLocale: const Locale('ar'),

      // ضروري ليصير الاتجاه RTL بالعربي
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