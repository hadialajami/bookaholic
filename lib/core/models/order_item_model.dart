class OrderItemModel {
  final int id;
  final int bookId;
  final String bookTitle;
  final int quantity;
  final DateTime dateReturn;
  final double price;

  const OrderItemModel({
    required this.id,
    required this.bookId,
    required this.bookTitle,
    required this.quantity,
    required this.dateReturn,
    required this.price,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> j) {
    final book = j['book'];
    return OrderItemModel(
      id: int.tryParse(j['id']?.toString() ?? '0') ?? 0,
      bookId: int.parse(
          (j['book_id'] ?? (book is Map ? book['id'] : 0)).toString()),
      bookTitle: (j['book_title'] ??
              (book is Map ? (book['name'] ?? book['title']) : '') ??
              '')
          .toString(),
      quantity: int.tryParse(j['quantity']?.toString() ?? '1') ?? 1,
      dateReturn: DateTime.parse(j['date_return'].toString()),
      price: double.tryParse(j['price']?.toString() ?? '0') ?? 0,
    );
  }
}