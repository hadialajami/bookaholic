import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/book_model.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../../controllers/books_controller.dart';
import '../widgets/admin_card.dart';
import 'book_form_dialog.dart';

class BooksView extends GetView<AdminBooksController> {
  const BooksView({super.key});

  // عرض الأعمدة: الكتاب، التصنيف، الكمية، السعر، الحالة، إجراءات
  static const _flex = [5, 2, 1, 2, 2, 2];

  void _openForm([BookModel? book]) {
    controller.prepareForm(book);
    Get.dialog(const BookFormDialog());
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) return const LoadingView();

      final books = controller.filtered;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppStrings.booksInLibrary.trParams({'n': '${controller.all.length}'}),
            style: AppTextStyles.muted,
          ),
          const SizedBox(height: 16),
          _toolbar(),
          const SizedBox(height: 20),
          Expanded(
            child: books.isEmpty
                ? EmptyState(
                    icon: Icons.menu_book_outlined,
                    title: AppStrings.noBooks.tr,
                  )
                : SingleChildScrollView(
                    child: AdminCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      child: Column(
                        children: [
                          _header(),
                          for (final b in books) _bookRow(b),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      );
    });
  }

  // ===== شريط البحث والتصنيفات وزر الإضافة =====
  Widget _toolbar() => Row(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 320,
            child: TextField(
              controller: controller.searchCtrl,
              onChanged: (v) => controller.query.value = v,
              decoration: InputDecoration(
                hintText: AppStrings.searchBooksHint.tr,
                prefixIcon: const Icon(Icons.search_rounded),
              ),
            ),
          ),
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _chip(AppStrings.filterAll.tr,
                    controller.categoryFilter.value == null,
                    () => controller.categoryFilter.value = null),
                for (final c in controller.categories)
                  _chip(c.name, controller.categoryFilter.value == c.id,
                      () => controller.categoryFilter.value = c.id),
              ],
            ),
          ),
          SizedBox(
            width: 180,
            child: AppButton(
              label: AppStrings.addBook.tr,
              icon: Icons.add,
              onPressed: () => _openForm(),
            ),
          ),
        ],
      );

  Widget _chip(String label, bool active, VoidCallback onTap) => Material(
        color: active ? AppColors.burgundy : AppColors.sand,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              label,
              style: AppTextStyles.body.copyWith(
                color: active ? AppColors.cream : AppColors.burgundy,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      );

  // ===== الجدول =====
  Widget _row(List<Widget> cells) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border)),
        ),
        child: Row(
          children: [
            for (var i = 0; i < cells.length; i++)
              Expanded(flex: _flex[i], child: cells[i]),
          ],
        ),
      );

  Widget _head(String text) => Text(text,
      style: AppTextStyles.muted.copyWith(fontWeight: FontWeight.w700));

  Widget _header() => _row([
        _head(AppStrings.colBook.tr),
        _head(AppStrings.colCategory.tr),
        _head(AppStrings.colQuantity.tr),
        _head(AppStrings.colPrice.tr),
        _head(AppStrings.colStatus.tr),
        _head(AppStrings.colActions.tr),
      ]);

  Widget _bookRow(BookModel b) => _row([
        Row(
          children: [
            Container(
              width: 40,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.sand,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.menu_book_rounded,
                  color: AppColors.burgundy),
            ),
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
                  Text(b.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.muted),
                ],
              ),
            ),
          ],
        ),
        Text(b.categoryName, style: AppTextStyles.body),
        Text('${b.quantity}',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
        Text('\$${b.price.toStringAsFixed(2)}',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: _statusPill(b.isAvailable),
        ),
        Row(
          children: [
            _iconBtn(Icons.edit_outlined, AppColors.sand, AppColors.burgundy,
                () => _openForm(b)),
            const SizedBox(width: 8),
            _iconBtn(Icons.delete_outline_rounded, AppColors.unpaidBg,
                AppColors.error, () => controller.delete(b)),
          ],
        ),
      ]);

  Widget _statusPill(bool available) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: available ? AppColors.paidBg : AppColors.unpaidBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          available ? AppStrings.inStock.tr : AppStrings.outOfStock.tr,
          style: AppTextStyles.muted.copyWith(
            color: available ? AppColors.green : AppColors.error,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      );

  Widget _iconBtn(IconData icon, Color bg, Color fg, VoidCallback onTap) =>
      Material(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Icon(icon, size: 20, color: fg),
          ),
        ),
      );
}