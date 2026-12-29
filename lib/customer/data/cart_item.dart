import '../../core/models/book_model.dart';

class CartItem {
  final BookModel book;
  int quantity;
  DateTime returnDate;

  CartItem({required this.book, this.quantity = 1, required this.returnDate});

  /// الصيغة اللي بيطلبها الباك: 2026-12-30
  String get returnDateText =>
      '${returnDate.year}-${returnDate.month.toString().padLeft(2, '0')}-${returnDate.day.toString().padLeft(2, '0')}';
}