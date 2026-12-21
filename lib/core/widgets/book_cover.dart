import 'package:flutter/material.dart';
import '../constants/app_text_styles.dart';
import '../models/book_model.dart';

/// غلاف الكتاب: صورة من الباك إن وُجدت، وإلا غلاف ملوّن بعنوان الكتاب
class BookCover extends StatelessWidget {
  final BookModel book;
  final double width;
  final double height;

  const BookCover(
      {super.key, required this.book, this.width = 80, this.height = 110});

  static const List<List<Color>> _palette = [
    [Color(0xFF0E5A55), Color(0xFF082B2E)],
    [Color(0xFF0A4F94), Color(0xFF1B78B8)],
    [Color(0xFF1E2F52), Color(0xFF0F1A30)],
    [Color(0xFFC8602F), Color(0xFF8E3B2B)],
    [Color(0xFF1A1213), Color(0xFF3B2A1E)],
    [Color(0xFF7A5599), Color(0xFFB77A9C)],
    [Color(0xFF6B2A2F), Color(0xFF240207)],
  ];

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadiusDirectional.only(
      topStart: Radius.circular(5),
      bottomStart: Radius.circular(5),
      topEnd: Radius.circular(10),
      bottomEnd: Radius.circular(10),
    );

    final url = book.coverUrl;
    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        width: width,
        height: height,
        child: (url != null && url.isNotEmpty)
            ? Image.network(url,
                fit: BoxFit.cover, errorBuilder: (_, __, ___) => _fallback())
            : _fallback(),
      ),
    );
  }

  Widget _fallback() {
    final colors = _palette[book.id.abs() % _palette.length];
    return Container(
      padding: const EdgeInsets.all(8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: colors),
      ),
      child: Text(
        book.title,
        textAlign: TextAlign.center,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.body.copyWith(
            color: Colors.white,
            fontSize: width * 0.13,
            fontWeight: FontWeight.w800,
            height: 1.2),
      ),
    );
  }
}