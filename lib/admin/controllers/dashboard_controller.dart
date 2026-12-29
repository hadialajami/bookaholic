import 'package:bookaholic/admin/services/book_service.dart';
import 'package:bookaholic/admin/services/admin_category_service.dart';
import 'package:get/get.dart';
import '../../core/constants/app_enums.dart';
import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';
import '../../core/models/order_model.dart';
import '../../core/services/api_exception.dart';
import '../../core/utils/snackbar_helper.dart';
import '../services/request_service.dart';
import 'admin_shell_controller.dart';

class DashboardController extends GetxController {
  final BookService _bookService = BookService();
  final CategoryService _categoryService = CategoryService();

  final RxBool isLoading = false.obs;
  final RxList<BookModel> books = <BookModel>[].obs;
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxList<OrderModel> orders = <OrderModel>[].obs;

  // الإحصاءات تنحسب محلياً من القوائم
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
    try {
      final b = await _bookService.getAll();
      final c = await _categoryService.getAll();
      books.assignAll(b);
      categories.assignAll(CategoryService.withCounts(c, b));
      orders.assignAll(await RequestService().getAll());
      Get.find<AdminShellController>().pendingCount.value = newOrders;
    } on ApiException catch (e) {
      AppSnack.err(e.message);
    } finally {
      isLoading.value = false;
    }
  }
}