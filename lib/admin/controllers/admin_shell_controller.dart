import 'package:get/get.dart';

class AdminShellController extends GetxController {
  final RxInt index = 0.obs; // الصفحة المفتوحة
  final RxInt pendingCount = 0.obs; // شارة "طلبات الاستعارة"، لاحقاً من الخادم
  final RxInt unreadCount = 0.obs; // شارة الجرس، لاحقاً من الخادم

  void go(int i) => index.value = i;
}