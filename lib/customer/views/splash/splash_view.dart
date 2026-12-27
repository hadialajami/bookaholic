import 'package:bookaholic/core/services/storage_service.dart';
import 'package:bookaholic/customer/data/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    // بعد ثانيتين: إذا في توكن محفوظ للرئيسية، وإلا للدخول
    // (يتطلب await GetStorage.init() بـ main قبل runApp)
    
    Future.delayed(const Duration(seconds: 2), () {
      // final token = GetStorage().read(ApiConstants.tokenKey);
      //       final loggedIn = kSkipAuth || Get.find<StorageService>().hasSession;
      // Get.offNamed(token != null ? AppRoutes.home : AppRoutes.login);
            final loggedIn = kSkipAuth || Get.find<StorageService>().hasSession;
      Get.offNamed(loggedIn ? AppRoutes.home : AppRoutes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.burgundy, AppColors.authBg],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppAssets.logo,
              width: 220,
              errorBuilder: (_, __, ___) => const Icon(
                  Icons.menu_book_rounded,
                  size: 120,
                  color: AppColors.cream),
            ),
            const SizedBox(height: 12),
            Text(AppStrings.appName.tr,
                style: AppTextStyles.wordmark.copyWith(fontSize: 44)),
          ],
        ),
      ),
    );
  }
}