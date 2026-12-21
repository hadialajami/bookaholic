import 'package:bookaholic/core/widgets/loading_overlay.dart';
import 'package:bookaholic/core/widgets/square_button.dart';
import 'package:bookaholic/customer/controllers/search_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/book_model.dart';
import '../../../core/widgets/book_cover.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';

import '../../controllers/favorites_controller.dart';


class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final BookSearchController c = Get.put(BookSearchController());
  final FavoritesController fav = Get.find<FavoritesController>();

  Widget _pill(String label,
      {bool selected = false, IconData? icon, required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? AppColors.burgundy : AppColors.sand,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label,
                style: AppTextStyles.body.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: selected ? AppColors.cream : AppColors.text)),
            if (icon != null) ...[
              const SizedBox(width: 6),
              Icon(icon, size: 14, color: AppColors.muted),
            ],
          ],
        ),
      ),
    );
  }

  Widget _title(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(t, style: AppTextStyles.title),
      );

  // قبل الكتابة: بحث حديث + تصفح حسب التصنيف
  Widget _suggestions() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        if (c.recent.isNotEmpty) ...[
          _title(AppStrings.recentSearches.tr),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final r in c.recent)
                _pill(r,
                    icon: Icons.history_rounded, onTap: () => c.useRecent(r)),
            ],
          ),
          const SizedBox(height: 24),
        ],
        _title(AppStrings.browseByCategory.tr),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final cat in c.categories)
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () =>
                    Get.toNamed(AppRoutes.categoryBooks, arguments: cat),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text(cat.name,
                      style: AppTextStyles.body
                          .copyWith(fontSize: 13, fontWeight: FontWeight.w700)),
                ),
              ),
          ],
        ),
      ],
    );
  }

  // بعد الكتابة: فلتر تصنيف + النتائج
  Widget _results() {
    final list = c.filtered;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              _pill(AppStrings.all.tr,
                  selected: c.selectedCategoryId.value == 0,
                  onTap: () => c.selectedCategoryId.value = 0),
              for (final cat in c.categories) ...[
                const SizedBox(width: 8),
                _pill(cat.name,
                    selected: c.selectedCategoryId.value == cat.id,
                    onTap: () => c.selectedCategoryId.value = cat.id),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(child: _resultsBody(list)),
      ],
    );
  }

  Widget _resultsBody(List<BookModel> list) {
    if (c.loading.value && c.results.isEmpty) return const LoadingView();
    if (c.errorMsg.value != null) {
      return ErrorView(message: c.errorMsg.value!, onRetry: c.retry);
    }
    if (list.isEmpty) {
      return EmptyState(
        icon: Icons.search_rounded,
        title: AppStrings.noResultsTitle.tr,
        subtitle: AppStrings.noResultsSub.tr,
        actionLabel: AppStrings.clearSearch.tr,
        onAction: c.clear,
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      itemCount: list.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        if (i == 0) {
          return Text(
              AppStrings.resultsFound.trParams({'n': '${list.length}'}),
              style: AppTextStyles.muted);
        }
        return _tile(list[i - 1]);
      },
    );
  }

  Widget _tile(BookModel b) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => c.openBook(b),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            BookCover(book: b, width: 58, height: 80),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(b.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body
                          .copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text('${b.categoryName} · ${b.author}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.muted.copyWith(fontSize: 12)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                          b.isAvailable
                              ? AppStrings.available.tr
                              : AppStrings.unavailable.tr,
                          style: AppTextStyles.body.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: b.isAvailable
                                  ? AppColors.green
                                  : AppColors.error)),
                      const SizedBox(width: 12),
                      Text(b.priceText,
                          style: AppTextStyles.body
                              .copyWith(fontWeight: FontWeight.w800)),
                    ],
                  ),
                ],
              ),
            ),
            Obx(() {
              final isFav = fav.isFav(b.id);
              return InkWell(
                onTap: () => fav.toggle(b.id),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Icon(
                      isFav
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 18,
                      color: AppColors.burgundy),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
              child: Row(
                children: [
                  SquareButton(
                      icon: Icons.arrow_back_rounded, onTap: () => Get.back()),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Obx(() => TextField(
                          controller: c.textController,
                          autofocus: true,
                          textInputAction: TextInputAction.search,
                          onChanged: c.onChanged,
                          onSubmitted: c.onSubmit,
                          style: AppTextStyles.body,
                          decoration: InputDecoration(
                            hintText: AppStrings.searchPlaceholder.tr,
                            hintStyle: AppTextStyles.muted,
                            prefixIcon: const Icon(Icons.search_rounded,
                                color: AppColors.burgundy),
                            suffixIcon: c.query.value.isEmpty
                                ? null
                                : IconButton(
                                    icon: const Icon(Icons.close_rounded,
                                        size: 20, color: AppColors.burgundy),
                                    onPressed: c.clear,
                                  ),
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 14),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(
                                  color: AppColors.burgundy, width: 1.5),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(
                                  color: AppColors.burgundy, width: 1.5),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(
                                  color: AppColors.burgundy, width: 1.5),
                            ),
                          ),
                        )),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(() => c.hasQuery ? _results() : _suggestions()),
            ),
          ],
        ),
      ),
    );
  }
}