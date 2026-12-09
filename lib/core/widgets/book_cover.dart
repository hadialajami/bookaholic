// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import '../constants/app_text_styles.dart';
// import '../models/book_model.dart';

// class BookCover extends StatelessWidget {
//   final BookModel book;
//   final double width;
//   final double height;

//   const BookCover({super.key, required this.book, this.width = 80, this.height = 110});


//   static const List<List<Color>> _palette = [
//     [Color(0xFF0E5A55), Color(0xFF082B2E)],
//     [Color(0xFF0A4F94), Color(0xFF1B78B8)],
//     [Color(0xFF1E2F52), Color(0xFF0F1A30)],
//     [Color(0xFFC8602F), Color(0xFF8E3B2B)],
//     [Color(0xFF1A1213), Color(0xFF3B2A1E)],
//     [Color(0xFF7A5599), Color(0xFFB77A9C)],
//     [Color(0xFF6B2A2F), Color(0xFF240207)],
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final radius = const BorderRadiusDirectional.only(
//       topStart: Radius.circular(5),
//       bottomStart: Radius.circular(5),
//       topEnd: Radius.circular(10),
//       bottomEnd: Radius.circular(10),
//     );

//     return ClipRRect(
//       borderRadius: radius,
//       child: SizedBox(
//         width: width,
//         height: height,
//         child: (book.coverUrl != null && book.coverUrl!.isNotEmpty)
//             ? CachedNetworkImage(
//                 imageUrl: book.coverUrl!,
//                 fit: BoxFit.cover,
//                 placeholder: (_, __) => _fallback(),
//                 errorWidget: (_, __, ___) => _fallback(),
//               )
//             : _fallback(),
//       ),
//     );
//   }


//   Widget _fallback() {
//     final c = _palette[book.id.abs() % _palette.length];
//     return Container(
//       padding: const EdgeInsets.all(6),
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//             begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: c),
//       ),
//       child: Text(
//         book.title,
//         textAlign: TextAlign.center,
//         maxLines: 4,
//         overflow: TextOverflow.ellipsis,
//         style: AppTextStyles.body.copyWith(
//             color: Colors.white,
//             fontSize: width * 0.13,
//             fontWeight: FontWeight.w800,
//             height: 1.2),
//       ),
//     );
//   }
// }