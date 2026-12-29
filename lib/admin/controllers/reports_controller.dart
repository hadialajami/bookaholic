import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/constants/app_enums.dart';
import '../../core/constants/app_strings.dart';
import '../../core/services/api_exception.dart';
import '../../core/services/api_service.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/snackbar_helper.dart';
import '../models/report_model.dart';

class AdminReportsController extends GetxController {
  final RxInt days = 90.obs;
  final RxList<ReportPoint> borrowed = <ReportPoint>[].obs;
  final RxList<ReportPoint> ordersCount = <ReportPoint>[].obs;
  final RxList<ReportPoint> topBooks = <ReportPoint>[].obs;
  final RxList<ReportPoint> _status = <ReportPoint>[].obs;
  List<ReportPoint> get byStatus => _status.toList();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  void setPeriod(int d) {
    days.value = d;
    load();
  }

  void exportPdf() => AppSnack.info(AppStrings.exportSoon.tr);

  List<(String, DateTime, DateTime)> _buckets(int d) {
    final t = DateHelper.today;
    if (d == 30) {
      return List.generate(4, (i) {
        final from = DateTime(t.year, t.month, t.day - 27 + i * 7);
        final to = DateTime(from.year, from.month, from.day + 6);
        return (DateHelper.format(from).substring(0, 5), from, to);
      });
    }
    final n = d == 90 ? 3 : 6;
    return List.generate(n, (i) {
      final from = DateTime(t.year, t.month - (n - 1 - i));
      final to = DateTime(from.year, from.month + 1, 0);
      return ('${from.month}/${from.year}', from, to);
    });
  }

  Future<Map<String, dynamic>> _get(String path, DateTime a, DateTime b) async {
    final res = await Get.find<ApiService>().get(path,
        query: {'from': DateHelper.toApi(a), 'to': DateHelper.toApi(b)});
    return res.map;
  }

  int _int(dynamic v) => int.tryParse('$v') ?? 0;

  Future<void> load() async {
    final d = days.value;
    final buckets = _buckets(d);
    final from = buckets.first.$2, to = buckets.last.$3;
    try {
      final b = await Future.wait(
          buckets.map((x) => _get(ApiConstants.reportBorrowed, x.$2, x.$3)));
      final o = await Future.wait(
          buckets.map((x) => _get(ApiConstants.reportOrders, x.$2, x.$3)));
      final top = await _get(ApiConstants.reportBorrowed, from, to);
      final sum = await _get(ApiConstants.reportOrders, from, to);
      if (d != days.value) return; // تغيّرت الفترة أثناء التحميل

      borrowed.assignAll([
        for (var i = 0; i < buckets.length; i++)
          ReportPoint(
              buckets[i].$1,
              ((b[i]['books'] ?? []) as List)
                  .fold<int>(0, (s, e) => s + _int(e['total_borrowed']))),
      ]);
      ordersCount.assignAll([
        for (var i = 0; i < buckets.length; i++)
          ReportPoint(buckets[i].$1, _int(o[i]['total_orders'])),
      ]);
      final books = [
        for (final e in (top['books'] ?? []) as List)
          ReportPoint('${e['bookName']}', _int(e['total_borrowed'])),
      ]..sort((x, y) => y.value.compareTo(x.value));
      topBooks.assignAll(books.take(5));
      final st = sum['by_status'];
      _status.assignAll([
        for (final s in OrderStatus.values)
          ReportPoint(s.label, _int(st is Map ? st[s.apiValue] : 0)),
      ]);
    } on ApiException catch (e) {
      AppSnack.err(e.message);
    }
  }
}