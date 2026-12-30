import 'package:bookaholic/customer/controllers/category_controller.dart';
import 'package:bookaholic/customer/controllers/orders_controller.dart';
import 'package:bookaholic/customer/controllers/profile_controller.dart';
import 'package:get/get.dart';
import 'home_controller.dart';

/// التبويب الحالي (0 رئيسية، 1 تصنيفات، 2 مفضلة، 3 طلباتي، 4 حسابي)
class ShellController extends GetxController {
  final index = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // كل ما انتقل المستخدم لتبويب نحدّث بياناته بصمت،
    // حتى تظهر إضافات المدير (تصنيفات وكتب) بدون إعادة تشغيل
    ever<int>(index, (i) {
      if (i == 0 && Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().load(silent: true);
      }
      if (i == 1 && Get.isRegistered<CategoriesController>()) {
        Get.find<CategoriesController>().load(silent: true);
        if (i == 3 && Get.isRegistered<OrdersController>()) {
  Get.find<OrdersController>().load(silent: true);
}
              if (i == 4 && Get.isRegistered<AccountController>()) {
        Get.find<AccountController>().load(silent: true);
      }
    
      }
    });
  }
}