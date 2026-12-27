import 'package:bookaholic/customer/controllers/shell_controller.dart';
import 'package:bookaholic/customer/views/categories/categories_view.dart'; // ← ملف الزبون
import 'package:bookaholic/customer/views/home/home_view.dart';
import 'package:bookaholic/customer/views/profile/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/empty_state.dart';


class MainShellView extends StatefulWidget {
  const MainShellView({super.key});

  @override
  State<MainShellView> createState() => _MainShellViewState();
}

class _MainShellViewState extends State<MainShellView> {
  final ShellController shell = Get.put(ShellController());

  // بالترتيب: رئيسية، تصنيفات، مفضلة، طلباتي، حسابي
  static const _items = [
    (Icons.home_outlined, Icons.home_rounded, AppStrings.navHome),
    (Icons.grid_view_outlined, Icons.grid_view_rounded, AppStrings.navCategories),
    (Icons.favorite_border_rounded, Icons.favorite_rounded, AppStrings.navFavorites),
    (Icons.receipt_long_outlined, Icons.receipt_long_rounded, AppStrings.navOrders),
    (Icons.person_outline_rounded, Icons.person_rounded, AppStrings.navAccount),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Obx(() => IndexedStack(
            index: shell.index.value,
            children: [
              const HomeView(),
              // TODO: تُستبدل بالشاشات الحقيقية لما نبنيها
                       const CategoriesView(),
              _soon(Icons.favorite_border_rounded, AppStrings.navFavorites),
              _soon(Icons.receipt_long_outlined, AppStrings.navOrders),
            const AccountView(), 
            ],
          )),
      bottomNavigationBar: _bottomBar(),
    );
  }

  Widget _soon(IconData icon, String titleKey) => SafeArea(
        child: EmptyState(
          icon: icon,
          title: titleKey.tr,
          subtitle: AppStrings.comingSoon.tr,
        ),
      );

  Widget _bottomBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border.all(color: AppColors.border),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
          child: Obx(() => Row(
                children: List.generate(_items.length, (i) {
                  final selected = shell.index.value == i;
                  final item = _items[i];
                  return Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => shell.index.value = i,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 56,
                            height: 34,
                            decoration: BoxDecoration(
                              color:
                                  selected ? AppColors.cream : Colors.transparent,
                              borderRadius: BorderRadius.circular(17),
                            ),
                            child: Icon(selected ? item.$2 : item.$1,
                                color: selected
                                    ? AppColors.burgundy
                                    : AppColors.muted),
                          ),
                          const SizedBox(height: 4),
                          Text(item.$3.tr,
                              style: AppTextStyles.muted.copyWith(
                                  fontSize: 11,
                                  color: selected
                                      ? AppColors.burgundy
                                      : AppColors.muted,
                                  fontWeight: selected
                                      ? FontWeight.w800
                                      : FontWeight.w500)),
                        ],
                      ),
                    ),
                  );
                }),
              )),
        ),
      ),
    );
  }
}