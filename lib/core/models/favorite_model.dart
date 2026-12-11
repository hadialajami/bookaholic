import 'book_model.dart';

class FavoriteModel {
  final int id;
  final int userId;
  final BookModel book;

  const FavoriteModel({
    required this.id,
    required this.userId,
    required this.book,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> j) => FavoriteModel(
        id: int.parse(j['id'].toString()),
        userId: int.tryParse(j['user_id']?.toString() ?? '0') ?? 0,
        // الكتاب بيجي داخل الرد كمفتاح book
        book: BookModel.fromJson(j['book'] as Map<String, dynamic>),
      );
}