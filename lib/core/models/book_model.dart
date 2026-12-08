class BookModel {
  final int id;
  final String title;
  final String author;
  final int categoryId;
  final String categoryName;
  final int quantity;
  final double price;
  final String description;
  final String? coverUrl;
  final bool isFavorite;

  const BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.categoryId,
    required this.categoryName,
    required this.quantity,
    required this.price,
    required this.description,
    this.coverUrl,
    this.isFavorite = false,
  });

  bool get isAvailable => quantity > 0;

  factory BookModel.fromJson(Map<String, dynamic> j) {
    // الخادم ممكن يرجّع التصنيف كائن أو رقم، فنتعامل مع الحالتين
    final cat = j['category'];
    return BookModel(
      id: int.parse(j['id'].toString()),
      title: (j['name'] ?? j['title'] ?? '').toString(),
      author: j['author']?.toString() ?? '',
      categoryId: int.tryParse(
              (j['category_id'] ?? (cat is Map ? cat['id'] : cat) ?? '0')
                  .toString()) ??
          0,
      categoryName: cat is Map
          ? (cat['name'] ?? cat['name_ar'] ?? '').toString()
          : (j['category_name'] ?? '').toString(),
      quantity: int.tryParse(j['quantity']?.toString() ?? '0') ?? 0,
      // الأرقام العشرية من Laravel بتجي نص أحياناً
      price: double.tryParse(j['price']?.toString() ?? '0') ?? 0,
      description: j['description']?.toString() ?? '',
      coverUrl: j['cover_url']?.toString(),
      isFavorite: j['is_favorite'] == true || j['is_favorite'] == 1,
    );
  }

  BookModel copyWith({int? quantity, bool? isFavorite}) => BookModel(
        id: id,
        title: title,
        author: author,
        categoryId: categoryId,
        categoryName: categoryName,
        quantity: quantity ?? this.quantity,
        price: price,
        description: description,
        coverUrl: coverUrl,
        isFavorite: isFavorite ?? this.isFavorite,
      );
}