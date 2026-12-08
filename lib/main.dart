import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:bookaholic/core/constants/app_strings.dart';
import 'package:bookaholic/core/localization/app_translations.dart';
import 'package:bookaholic/core/localization/locale_controller.dart';
import 'package:bookaholic/core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put(LocaleController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lc = Get.find<LocaleController>();
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      translations: AppTranslations(),
      locale: lc.locale.value,
      fallbackLocale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(AppStrings.login.tr),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () =>
                    lc.changeLanguage(lc.isArabic ? 'en' : 'ar'),
                child: const Text('AR / EN'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}