import 'package:bookaholic/core/widgets/book_card.dart';
import 'package:bookaholic/core/widgets/loading_overlay.dart';
import 'package:bookaholic/core/widgets/square_button.dart';
import 'package:bookaholic/customer/views/cart/cart_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/book_model.dart';
import '../../../core/utils/category_icons.dart';
import '../../../core/widgets/book_cover.dart';
import '../../../core/widgets/error_view.dart';
import '../../controllers/cart_controller.dart';

import '../../controllers/home_controller.dart';
import '../../controllers/shell_controller.dart';


/// محتوى تبويب الرئيسية (بدون Scaffold، لأن الـ Scaffold في MainShellView)
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeController c = Get.put(HomeController());
  final CartController cart = Get.find<CartController>();

  @override
@override
Widget build(BuildContext context) {
  return SafeArea(
    bottom: false,
    child: Obx(() {
      if (c.loading.value) return const LoadingView();
      if (c.errorMsg.value != null) {
        return ErrorView(message: c.errorMsg.value!, onRetry: c.load);
      }
      return RefreshIndicator(
        color: AppColors.burgundy,
        onRefresh: () => c.load(silent: true),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            _header(),
            const SizedBox(height: 16),
            _searchBar(),
            const SizedBox(height: 20),
            if (c.featured.value != null) _featuredCard(c.featured.value!),
            const SizedBox(height: 24),
            _sectionHeader(
              AppStrings.categories.tr,
              onViewAll: () => Get.find<ShellController>().index.value = 1,
            ),
            const SizedBox(height: 12),
            _categoriesRow(),
            const SizedBox(height: 24),
            _sectionHeader(AppStrings.mostBorrowed.tr,
                onViewAll: c.comingSoon),
            const SizedBox(height: 12),
            _popularRow(),
          ],
        ),
      );
    }),
  );
}

  // ===== الهيدر: الصورة + الترحيب + إشعارات + سلة =====
  Widget _header() {
    final name = c.userName;
    final initial = String.fromCharCode(name.runes.first);

    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
              color: AppColors.burgundy, shape: BoxShape.circle),
          child: Text(initial,
              style: AppTextStyles.title.copyWith(color: AppColors.cream)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.helloUser.trParams({'name': name}),
                  style: AppTextStyles.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              Text(AppStrings.whatToRead.tr, style: AppTextStyles.muted),
            ],
          ),
        ),
        // الإشعارات (نقطة حمراء إذا في غير مقروء)
        Stack(
          clipBehavior: Clip.none,
          children: [
            SquareButton(
                icon: Icons.notifications_none_rounded, onTap: c.comingSoon),
            if (c.hasUnread.value)
              PositionedDirectional(
                top: 10,
                end: 10,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                      color: AppColors.error, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
        const SizedBox(width: 8),
        // السلة مع عدد العناصر
     SquareButton(
  icon: Icons.shopping_bag_outlined,
  badge: cart.count.value,
  onTap: () => Get.toNamed(AppRoutes.cart),
),
      ],
    );
  }

  // ===== شريط البحث (للضغط، يفتح شاشة البحث) =====
  Widget _searchBar() {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: () => Get.toNamed(AppRoutes.search),
      child: Container(
        height: 54,
        padding: const EdgeInsetsDirectional.only(start: 8, end: 16),
        decoration: BoxDecoration(
          color: AppColors.sand,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                  color: AppColors.burgundy, shape: BoxShape.circle),
              child: const Icon(Icons.search_rounded,
                  size: 20, color: AppColors.cream),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(AppStrings.searchHint.tr, style: AppTextStyles.muted),
            ),
          ],
        ),
      ),
    );
  }

  // ===== كتاب الأسبوع =====
  Widget _featuredCard(BookModel book) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.burgundy, AppColors.deep],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.cream.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(AppStrings.bookOfWeek.tr,
                      style: AppTextStyles.muted
                          .copyWith(color: AppColors.cream, fontSize: 12)),
                ),
                const SizedBox(height: 14),
                Text(book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.h2
                        .copyWith(color: AppColors.cream, fontSize: 24)),
                const SizedBox(height: 4),
                Text(book.author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.muted
                        .copyWith(color: AppColors.cream.withOpacity(0.8))),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () =>
                      Get.toNamed(AppRoutes.bookDetails, arguments: book),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.cream,
                    foregroundColor: AppColors.burgundy,
                    minimumSize: const Size(0, 42),
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22)),
                  ),
                  child: Text(AppStrings.borrowNow.tr,
                      style: AppTextStyles.button.copyWith(fontSize: 14)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Transform.rotate(
            angle: 0.1,
            child: BookCover(book: book, width: 104, height: 146),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, {required VoidCallback onViewAll}) {
    return Row(
      children: [
        Text(title, style: AppTextStyles.h2.copyWith(fontSize: 20)),
        const Spacer(),
        InkWell(
          onTap: onViewAll,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Text(AppStrings.viewAll.tr,
                style: AppTextStyles.body.copyWith(
                    color: AppColors.burgundy, fontWeight: FontWeight.w700)),
          ),
        ),
      ],
    );
  }

  // ===== التصنيفات (قائمة أفقية) =====
  Widget _categoriesRow() {
    return SizedBox(
      height: 104,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: c.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, i) {
          final cat = c.categories[i];
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Get.toNamed(AppRoutes.categoryBooks, arguments: cat),
            child: SizedBox(
              width: 76,
              child: Column(
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: AppColors.sand,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Icon(categoryIcon(cat.id),
                        color: AppColors.burgundy),
                  ),
                  const SizedBox(height: 8),
                  Text(cat.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body
                          .copyWith(fontWeight: FontWeight.w700, fontSize: 13)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ===== الأكثر استعارة (قائمة أفقية) =====
  Widget _popularRow() {
    return SizedBox(
      height: 290,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: c.popular.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, i) =>
            BookCard(book: c.popular[i], width: 150, coverHeight: 210),
      ),
    );
  }
}