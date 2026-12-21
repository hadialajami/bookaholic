class BookModel {
  final int id;
  final String title; // bookName
  final String author;
  final int categoryId; // bookType
  final String categoryName; // type.typeName
  final int quantity;
  final double price;
  final String description; // details
  final bool available; // isAvailable
  final String? coverUrl;
  final int maxDays;
  final bool isFavorite; // محلي: الباك لا يرجّعه

  const BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.categoryId,
    required this.categoryName,
    required this.quantity,
    required this.price,
    required this.description,
    required this.available,
    this.coverUrl,
    this.maxDays = 14,
    this.isFavorite = false,
  });

  bool get isAvailable => available && quantity > 0;
   String get priceText => '\$${price.toStringAsFixed(2)}';

  factory BookModel.fromJson(Map<String, dynamic> j) {
    final type = j['type'];
    final qty = int.tryParse(j['quantity']?.toString() ?? '0') ?? 0;
    return BookModel(
      id: int.parse(j['id'].toString()),
      title: j['bookName']?.toString() ?? '',
      author: j['author']?.toString() ?? '',
      categoryId: int.tryParse(
              (j['bookType'] ?? (type is Map ? type['id'] : 0)).toString()) ??
          0,
      categoryName: type is Map
          ? (type['typeName'] ??
                  type['ArabicType'] ??
                  type['EnglishType'] ??
                  '')
              .toString()
          : '',
      quantity: qty,
      price: double.tryParse(j['price']?.toString() ?? '0') ?? 0,
      description: j['details']?.toString() ?? '',
      available: j.containsKey('isAvailable')
          ? (j['isAvailable'] == true || j['isAvailable'] == 1)
          : qty > 0,
      coverUrl: j['cover_url']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'bookName': title,
        'bookType': categoryId,
        'author': author,
        'quantity': quantity,
        'price': price,
        'details': description,
      };

  BookModel copyWith({int? quantity, bool? isFavorite}) => BookModel(
        id: id,
        title: title,
        author: author,
        categoryId: categoryId,
        categoryName: categoryName,
        quantity: quantity ?? this.quantity,
        price: price,
        description: description,
        available: quantity != null ? quantity > 0 : available,
        coverUrl: coverUrl,
        maxDays: maxDays,
        isFavorite: isFavorite ?? this.isFavorite,
      );
}