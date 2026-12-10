import 'dart:async';
import 'dart:ui' show VoidCallback;

class Debouncer {
  final Duration delay;
  Timer? _timer;

  Debouncer({this.delay = const Duration(milliseconds: 300)});

  // كل استدعاء جديد يلغي السابق، وينفَّذ فقط إن توقف الاستدعاء delay كاملة
  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() => _timer?.cancel();
}