import 'package:get/get.dart';
import '../../core/constants/app_enums.dart';
import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';
import '../../core/models/order_model.dart';
import '../data/admin_dummy_data.dart';

class DashboardController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxList<BookModel> books = <BookModel>[].obs;
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxList<OrderModel> orders = <OrderModel>[].obs;

  // الإحصاءات تنحسب محلياً من القوائم (الخادم ما عنده مسار للوحة المعلومات)
  int get totalBooks => books.length;
  int get availableCopies => books.fold(0, (sum, b) => sum + b.quantity);
  int get newOrders =>
      orders.where((o) => o.status == OrderStatus.preparing).length;
  int get borrowedNow =>
      orders.where((o) => o.status == OrderStatus.sent).length;
  List<OrderModel> get recentOrders => orders.take(5).toList();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    // TODO: استبدال البيانات الوهمية باستدعاء book_service و order_service
    await Future.delayed(const Duration(milliseconds: 300));
    books.assignAll(AdminDummyData.books);
    categories.assignAll(AdminDummyData.categories);
    orders.assignAll(AdminDummyData.orders);
    isLoading.value = false;
  }
}