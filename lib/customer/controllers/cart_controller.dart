import 'package:get/get.dart';
import '../data/dummy_data.dart';

class CartController extends GetxController {
  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
    if (kUseDummyData) count.value = 2; // TODO(ربط): من عناصر السلة الفعلية
  }
}