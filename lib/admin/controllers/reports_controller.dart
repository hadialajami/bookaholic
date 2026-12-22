import 'package:get/get.dart';
import '../../core/constants/app_enums.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/snackbar_helper.dart';
import '../data/admin_dummy_data.dart';
import '../models/report_model.dart';

class AdminReportsController extends GetxController {
  /// الفترة بالأيام: 30 | 90 | 180
  final RxInt days = 90.obs;

  final RxList<ReportPoint> borrowed = <ReportPoint>[].obs;
  final RxList<ReportPoint> ordersCount = <ReportPoint>[].obs;
  final RxList<ReportPoint> topBooks = <ReportPoint>[].obs;

  // أرقام وهمية لكل فترة (لحد ما يجهز مسار التقارير)
  static const _borrowed = {
    30: [12, 18, 15, 22],
    90: [41, 58, 67],
    180: [30, 36, 44, 41, 58, 67],
  };
  static const _orders = {
    30: [8, 11, 9, 14],
    90: [26, 35, 40],
    180: [20, 24, 27, 26, 35, 40],
  };

  @override
  void onInit() {
    super.onInit();
    _build();
  }

  void setPeriod(int d) {
    days.value = d;
    _build();
  }

  void exportPdf() {
    // TODO: pdf + printing
    AppSnack.info(AppStrings.exportSoon.tr);
  }

  /// الطلبات حسب الحالة، من الطلبات الوهمية
  List<ReportPoint> get byStatus => OrderStatus.values
      .map((s) => ReportPoint(
            s.label,
            AdminDummyData.orders.where((o) => o.status == s).length,
          ))
      .toList();

  List<String> _labels(int d) {
    final now = DateTime.now();
    if (d == 30) {
      // 4 أسابيع: تاريخ بداية كل أسبوع
      return List.generate(4, (i) {
        final start = now.subtract(Duration(days: 28 - i * 7));
        return DateHelper.format(start).substring(0, 5);
      });
    }
    final months = d == 90 ? 3 : 6;
    return List.generate(months, (i) {
      final m = DateTime(now.year, now.month - (months - 1 - i));
      return '${m.month.toString().padLeft(2, '0')}/${m.year}';
    });
  }

  void _build() {
    final labels = _labels(days.value);
    final b = _borrowed[days.value]!;
    final o = _orders[days.value]!;

    borrowed.assignAll([
      for (var i = 0; i < labels.length; i++) ReportPoint(labels[i], b[i]),
    ]);
    ordersCount.assignAll([
      for (var i = 0; i < labels.length; i++) ReportPoint(labels[i], o[i]),
    ]);

    // TODO: من مسار التقارير لما يجهز
    topBooks.assignAll(const [
      ReportPoint('مئة عام من العزلة', 58),
      ReportPoint('الأسود يليق بك', 47),
      ReportPoint('Clean Code', 42),
      ReportPoint('العاقل', 36),
      ReportPoint('Flutter in Action', 31),
    ]);
  }
}