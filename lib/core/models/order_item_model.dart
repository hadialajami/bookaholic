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
double get subtotal => quantity * price;
  factory OrderItemModel.fromJson(Map<String, dynamic> j) {
    final book = j['book'];
    return OrderItemModel(
      id: int.tryParse(j['id']?.toString() ?? '0') ?? 0,
      bookId: int.parse(
        (j['book_id'] ?? (book is Map ? book['id'] : 0)).toString(),
      ),
      bookTitle: book is Map ? '${book['bookName'] ?? ''}' : '',
      dateReturn: DateTime.parse(j['return_date'].toString()),
      price:
          double.tryParse(
            '${j['price'] ?? (book is Map ? book['price'] : 0)}',
          ) ??
          0,
      quantity: int.tryParse(j['quantity']?.toString() ?? '1') ?? 1,
    );
  }
}
