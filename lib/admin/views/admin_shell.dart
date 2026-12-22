import 'package:bookaholic/admin/views/widgets/sidebar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/lang_toggle.dart';
import '../controllers/admin_shell_controller.dart';
import 'categories/categories_view.dart';
import 'dashboard/dashboard_view.dart';
import 'books/books_view.dart';
import 'requests/requests_view.dart';
import 'customers/customers_view.dart';
import 'reports/reports_view.dart';
import 'widgets/notification_dropdown.dart';

class AdminShell extends GetView<AdminShellController> {
  const AdminShell({super.key});

  // (أيقونة، مفتاح النص): الترتيب نفسه بالتصميم
  static const _nav = [
    (Icons.grid_view_rounded, AppStrings.navDashboard),
    (Icons.menu_book_outlined, AppStrings.navBooks),
    (Icons.sell_outlined, AppStrings.navCategories),
    (Icons.receipt_long_outlined, AppStrings.navRequests),
    (Icons.people_outline_rounded, AppStrings.navBorrowers),
    (Icons.bar_chart_rounded, AppStrings.navReports),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // أول عنصر بالـ Row بيطلع يمين بالعربي ويسار بالإنجليزي تلقائياً
      body: Row(children: [_sidebar(), _content()]),
    );
  }

  /// الصفحة الظاهرة حسب العنصر المختار. الباقي مؤقتاً فاضي.
  Widget _page(int i) {
    switch (i) {
      case 0:
        return const DashboardView();
      case 1:
        return const BooksView();
      case 2:
        return const CategoriesView();
      case 3:
        return const RequestsView();
      case 4:
        return const CustomersView();
      case 5:
        return const ReportsView();
      default:
        return Center(child: Text(_nav[i].$2.tr, style: AppTextStyles.muted));
    }
  }

  Widget _sidebar() => Container(
    width: 260,
    color: AppColors.deep,
    padding: const EdgeInsets.all(AppSizes.pad),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _brand(),
        const SizedBox(height: 28),
        Obx(
          () => Column(
            children: [
              for (var i = 0; i < _nav.length; i++)
                SidebarItem(
                  label: _nav[i].$2.tr,
                  icon: _nav[i].$1,
                  active: controller.index.value == i,
                  badge: i == 3 ? controller.pendingCount.value : 0,
                  onTap: () => controller.go(i),
                ),
            ],
          ),
        ),
        const Spacer(),
        const LangToggle(color: AppColors.cream),
        const SizedBox(height: 12),
        _userCard(),
      ],
    ),
  );

  Widget _brand() => Row(
    children: [
      Image.asset(
        AppAssets.loginBook,
        width: 44,
        errorBuilder: (_, _, _) => const Icon(
          Icons.menu_book_rounded,
          size: 40,
          color: AppColors.cream,
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.appName.tr,
              style: AppTextStyles.wordmark.copyWith(fontSize: 26),
            ),
            Text(
              AppStrings.adminPanel.tr,
              style: AppTextStyles.muted.copyWith(
                color: AppColors.cream.withValues(alpha: 0.7),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _userCard() => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppColors.burgundy.withValues(alpha: 0.5),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      children: [
        const CircleAvatar(
          backgroundColor: AppColors.cream,
          foregroundColor: AppColors.deep,
          child: Icon(Icons.person_outline_rounded),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            AppStrings.libraryManager.tr,
            style: AppTextStyles.body.copyWith(
              color: AppColors.cream,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.logout_rounded, color: AppColors.cream),
          onPressed: controller.logout,
        ),
      ],
    ),
  );

  Widget _content() => Expanded(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Obx(
                  () => Text(
                    _nav[controller.index.value].$2.tr,
                    style: AppTextStyles.h2.copyWith(fontSize: 28),
                  ),
                ),
              ),
              _bell(),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(child: Obx(() => _page(controller.index.value))),
        ],
      ),
    ),
  );

  Widget _bell() => Obx(
    () => Badge(
      isLabelVisible: controller.unreadCount.value > 0,
      label: Text('${controller.unreadCount.value}'),
      backgroundColor: AppColors.burgundy,
      child: Material(
        color: AppColors.sand,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: showNotificationsDropdown,
          child: const Padding(
            padding: EdgeInsets.all(12),
            child: Icon(
              Icons.notifications_none_rounded,
              color: AppColors.burgundy,
            ),
          ),
        ),
      ),
    ),
  );
}
