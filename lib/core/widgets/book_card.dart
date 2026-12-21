import 'package:bookaholic/customer/controllers/favorites_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/models/book_model.dart';
import '../../core/widgets/book_cover.dart';


class BookCard extends StatelessWidget {
  final BookModel book;
  final double? width; // إن لم تُحدَّد: عرض الخلية المتاحة
  final double? coverHeight;

  const BookCard({super.key, required this.book, this.width, this.coverHeight});

  @override
  Widget build(BuildContext context) {
    final fav = Get.find<FavoritesController>();

    return LayoutBuilder(builder: (context, cons) {
      final w = width ?? cons.maxWidth;
      final h = coverHeight ?? w * 1.3;

      return SizedBox(
        width: w,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => Get.toNamed(AppRoutes.bookDetails, arguments: book),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  BookCover(book: book, width: w, height: h),
                  PositionedDirectional(
                    top: 8,
                    start: 8,
                    child: Obx(() {
                      final isFav = fav.isFav(book.id);
                      return InkWell(
                        onTap: () => fav.toggle(book.id),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: AppColors.cream.withOpacity(0.92),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isFav
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            size: 18,
                            color: AppColors.burgundy,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(book.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.body
                      .copyWith(fontWeight: FontWeight.w700)),
              Text(book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.muted.copyWith(fontSize: 12)),
            ],
          ),
        ),
      );
    });
  }
}