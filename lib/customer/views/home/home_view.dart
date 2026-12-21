import 'package:bookaholic/core/widgets/loading_overlay.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/book_model.dart';
import '../../../core/models/category_model.dart';
import '../../../core/widgets/book_cover.dart';
import '../../../core/widgets/error_view.dart';
import '../../controllers/home_controller.dart';
import '../../controllers/shell_controller.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/utils/category_icons.dart';
import '../../controllers/cart_controller.dart';

/// محتوى تبويب الرئيسية (بدون Scaffold، لأن الـ Scaffold في MainShellView)
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeController c = Get.put(HomeController());
    final CartController cart = Get.find<CartController>();

  // أيقونة كل تصنيف حسب رقمه (والباقي بالتدوير)



  @override
  Widget build(BuildContext context) {
    return Scaffold();
  //   return SafeArea(
  //     bottom: false,
  //     child: Obx(() {
  //       if (c.loading.value) return const LoadingView();
  //       if (c.errorMsg.value != null) {
  //         return ErrorView(message: c.errorMsg.value!, onRetry: c.load);
  //       }
  //       return RefreshIndicator(
  //         color: AppColors.burgundy,
  //         onRefresh: c.load,
  //         child: ListView(
  //           padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
  //           children: [
  //             _header(),
  //             const SizedBox(height: 16),
  //             _searchBar(),
  //             const SizedBox(height: 20),
  //             if (c.featured.value != null) _featuredCard(c.featured.value!),
  //             const SizedBox(height: 24),
  //             _sectionHeader(AppStrings.categories.tr,
  //                 onViewAll: () => Get.find<ShellController>().index.value = 1),
  //             const SizedBox(height: 12),
  //             _categoriesRow(),
  //             const SizedBox(height: 24),
  //             _sectionHeader(AppStrings.mostBorrowed.tr,
  //                 onViewAll: c.comingSoon),
  //             const SizedBox(height: 12),
  //             _popularRow(),
  //           ],
  //         ),
  //       );
  //     }),
  //   );
  // }

  // // ===== الهيدر =====
  // Widget _header() {
  //   final initial = c.userName.characters.first;
  //   return Row(
  //     children: [
  //       Container(
  //         width: 48,
  //         height: 48,
  //         alignment: Alignment.center,
  //         decoration: const BoxDecoration(
  //             color: AppColors.burgundy, shape: BoxShape.circle),
  //         child: Text(initial,
  //             style: AppTextStyles.title.copyWith(color: AppColors.cream)),
  //       ),
  //       const SizedBox(width: 12),
  //       Expanded(
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(AppStrings.helloUser.trParams({'name': c.userName}),
  //                 style: AppTextStyles.title,
  //                 maxLines: 1,
  //                 overflow: TextOverflow.ellipsis),
  //             Text(AppStrings.whatToRead.tr, style: AppTextStyles.muted),
  //           ],
  //         ),
  //       ),
  //       // إشعارات
  //       _iconButton(Icons.notifications_none_rounded,
  //           onTap: c.comingSoon, dot: c.hasUnread.value),
  //       const SizedBox(width: 8),
  //       // السلة
  //       _iconButton(Icons.shopping_bag_outlined,
  //           onTap:() => Get.toNamed(AppRoutes.cart), badge:  cart.count.value),
  //     ],
  //   );
  // }

  // Widget _iconButton(IconData icon,
  //     {required VoidCallback onTap, int badge = 0, bool dot = false}) {
  //   return InkWell(
  //     borderRadius: BorderRadius.circular(14),
  //     onTap: onTap,
  //     child: SizedBox(
  //       width: 46,
  //       height: 46,
  //       child: Stack(
  //         clipBehavior: Clip.none,
  //         children: [
  //           Container(
  //             width: 46,
  //             height: 46,
  //             decoration: BoxDecoration(
  //               color: AppColors.card,
  //               borderRadius: BorderRadius.circular(14),
  //               border: Border.all(color: AppColors.border),
  //             ),
  //             child: Icon(icon, color: AppColors.burgundy),
  //           ),
  //           if (badge > 0)
  //             PositionedDirectional(
  //               top: -6,
  //               start: -6,
  //               child: Container(
  //                 constraints:
  //                     const BoxConstraints(minWidth: 20, minHeight: 20),
  //                 alignment: Alignment.center,
  //                 decoration: const BoxDecoration(
  //                     color: AppColors.burgundy, shape: BoxShape.circle),
  //                 child: Text('$badge',
  //                     style: AppTextStyles.muted.copyWith(
  //                         color: AppColors.cream,
  //                         fontSize: 11,
  //                         fontWeight: FontWeight.w700)),
  //               ),
  //             ),
  //           if (dot)
  //             PositionedDirectional(
  //               top: 10,
  //               end: 10,
  //               child: Container(
  //                 width: 8,
  //                 height: 8,
  //                 decoration: const BoxDecoration(
  //                     color: AppColors.error, shape: BoxShape.circle),
  //               ),
  //             ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // // ===== البحث (للضغط فقط، يفتح شاشة البحث لاحقاً) =====
  // Widget _searchBar() {
  //   return InkWell(
  //     borderRadius: BorderRadius.circular(30),
  //     onTap: c.comingSoon, // TODO(route): AppRoutes.search
  //     child: Container(
  //       height: 54,
  //       padding: const EdgeInsetsDirectional.only(start: 8, end: 16),
  //       decoration: BoxDecoration(
  //         color: AppColors.sand,
  //         borderRadius: BorderRadius.circular(30),
  //       ),
  //       child: Row(
  //         children: [
  //           Container(
  //             width: 38,
  //             height: 38,
  //             decoration: const BoxDecoration(
  //                 color: AppColors.burgundy, shape: BoxShape.circle),
  //             child: const Icon(Icons.search_rounded,
  //                 size: 20, color: AppColors.cream),
  //           ),
  //           const SizedBox(width: 12),
  //           Expanded(
  //             child: Text(AppStrings.searchHint.tr, style: AppTextStyles.muted),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // // ===== كتاب الأسبوع =====
  // Widget _featuredCard(BookModel book) {
  //   return Container(
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(24),
  //       gradient: const LinearGradient(
  //         begin: Alignment.topLeft,
  //         end: Alignment.bottomRight,
  //         colors: [AppColors.burgundy, AppColors.deep],
  //       ),
  //     ),
  //     child: Row(
  //       children: [
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Container(
  //                 padding:
  //                     const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
  //                 decoration: BoxDecoration(
  //                   color: AppColors.cream.withOpacity(0.15),
  //                   borderRadius: BorderRadius.circular(12),
  //                 ),
  //                 child: Text(AppStrings.bookOfWeek.tr,
  //                     style: AppTextStyles.muted
  //                         .copyWith(color: AppColors.cream, fontSize: 12)),
  //               ),
  //               const SizedBox(height: 14),
  //               Text(book.title,
  //                   maxLines: 2,
  //                   overflow: TextOverflow.ellipsis,
  //                   style: AppTextStyles.h2
  //                       .copyWith(color: AppColors.cream, fontSize: 24)),
  //               const SizedBox(height: 4),
  //               Text(book.author,
  //                   style: AppTextStyles.muted
  //                       .copyWith(color: AppColors.cream.withOpacity(0.8))),
  //               const SizedBox(height: 16),
  //               ElevatedButton(
  //                 onPressed:() => Get.toNamed(AppRoutes.bookDetails), // TODO(route): تفاصيل الكتاب
  //                 style: ElevatedButton.styleFrom(
  //                   backgroundColor: AppColors.cream,
  //                   foregroundColor: AppColors.burgundy,
  //                   minimumSize: const Size(0, 42),
  //                   padding: const EdgeInsets.symmetric(horizontal: 18),
  //                   shape: RoundedRectangleBorder(
  //                       borderRadius: BorderRadius.circular(22)),
  //                 ),
  //                 child: Text(AppStrings.borrowNow.tr,
  //                     style: AppTextStyles.button.copyWith(fontSize: 14)),
  //               ),
  //             ],
  //           ),
  //         ),
  //         const SizedBox(width: 12),
  //         Transform.rotate(
  //           angle: 0.1,
  //           child: BookCover(book: book, width: 104, height: 146),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _sectionHeader(String title, {required VoidCallback onViewAll}) {
  //   return Row(
  //     children: [
  //       Text(title, style: AppTextStyles.h2.copyWith(fontSize: 20)),
  //       const Spacer(),
  //       InkWell(
  //         onTap: onViewAll,
  //         child: Padding(
  //           padding: const EdgeInsets.all(4),
  //           child: Text(AppStrings.viewAll.tr,
  //               style: AppTextStyles.body.copyWith(
  //                   color: AppColors.burgundy, fontWeight: FontWeight.w700)),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // // ===== التصنيفات =====
  // Widget _categoriesRow() {
  //   return SizedBox(
  //     height: 104,
  //     child: ListView.separated(
  //       scrollDirection: Axis.horizontal,
  //       itemCount: c.categories.length,
  //       separatorBuilder: (_, __) => const SizedBox(width: 14),
  //       itemBuilder: (_, i) {
  //         final cat = c.categories[i];
  //         return InkWell(
  //           borderRadius: BorderRadius.circular(20),
  //           onTap: c.comingSoon, // TODO(route): AppRoutes.categoryBooks
  //           child: SizedBox(
  //             width: 76,
  //             child: Column(
  //               children: [
  //                 Container(
  //                   width: 68,
  //                   height: 68,
  //                   decoration: BoxDecoration(
  //                     color: AppColors.sand,
  //                     shape: BoxShape.circle,
  //                     border: Border.all(color: AppColors.border),
  //                   ),
  //                   child: Icon(categoryIcon(cat.id), color: AppColors.burgundy),
  //                 ),
  //                 const SizedBox(height: 8),
  //                 Text(cat.name,
  //                     maxLines: 1,
  //                     overflow: TextOverflow.ellipsis,
  //                     style: AppTextStyles.body
  //                         .copyWith(fontWeight: FontWeight.w700, fontSize: 13)),
  //               ],
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  // // ===== الأكثر استعارة =====
  // Widget _popularRow() {
  //   return SizedBox(
  //     height: 290,
  //     child: ListView.separated(
  //       scrollDirection: Axis.horizontal,
  //       itemCount: c.popular.length,
  //       separatorBuilder: (_, __) => const SizedBox(width: 14),
  //       itemBuilder: (_, i) => _bookCard(c.popular[i]),
  //     ),
  //   );
  // }

  // Widget _bookCard(BookModel book) {
  //   return SizedBox(
  //     width: 150,
  //     child: InkWell(
  //       borderRadius: BorderRadius.circular(14),
  //       onTap: c.comingSoon, // TODO(route): AppRoutes.bookDetails
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Stack(
  //             children: [
  //               BookCover(book: book, width: 150, height: 210),
  //               PositionedDirectional(
  //                 top: 8,
  //                 start: 8,
  //                 child: Obx(() {
  //                   final fav = c.favoriteIds.contains(book.id);
  //                   return InkWell(
  //                     onTap: () => c.toggleFavorite(book.id),
  //                     child: Container(
  //                       width: 34,
  //                       height: 34,
  //                       decoration: BoxDecoration(
  //                         color: AppColors.cream.withOpacity(0.92),
  //                         shape: BoxShape.circle,
  //                       ),
  //                       child: Icon(
  //                         fav
  //                             ? Icons.favorite_rounded
  //                             : Icons.favorite_border_rounded,
  //                         size: 18,
  //                         color: AppColors.burgundy,
  //                       ),
  //                     ),
  //                   );
  //                 }),
  //               ),
  //             ],
  //           ),
  //           const SizedBox(height: 8),
  //           Text(book.title,
  //               maxLines: 1,
  //               overflow: TextOverflow.ellipsis,
  //               style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
  //           Text(book.author,
  //               maxLines: 1,
  //               overflow: TextOverflow.ellipsis,
  //               style: AppTextStyles.muted.copyWith(fontSize: 12)),
  //         ],
  //       ),
  //     ),
  //   );
  }
}