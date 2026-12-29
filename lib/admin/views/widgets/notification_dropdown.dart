import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/notification_model.dart';
import '../../controllers/admin_notifications_controller.dart';

/// يفتح قائمة الإشعارات تحت الجرس
void showNotificationsDropdown() {
  Get.generalDialog(
    barrierDismissible: true,
    barrierLabel: 'close',
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 150),
    pageBuilder: (_, _, _) => const Align(
      alignment: AlignmentDirectional.topEnd,
      child: Padding(
        padding: EdgeInsets.only(top: 88, left: 32, right: 32),
        child: NotificationDropdown(),
      ),
    ),
    transitionBuilder: (_, anim, _, child) =>
        FadeTransition(opacity: anim, child: child),
  );
}

class NotificationDropdown extends GetView<AdminNotificationsController> {
  const NotificationDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      elevation: 8,
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: 380,
        child: Obx(() {
          final list = controller.items.toList();

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(AppStrings.notificationsTitle.tr,
                          style: AppTextStyles.title),
                    ),
                    TextButton(
                      onPressed: controller.markAllRead,
                      child: Text(AppStrings.markAllRead.tr,
                          style: AppTextStyles.muted.copyWith(
                              color: AppColors.burgundy,
                              fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: AppColors.border),
              if (list.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(AppStrings.noNotifications.tr,
                      textAlign: TextAlign.center, style: AppTextStyles.muted),
                )
              else
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 420),
                  child: ListView(
                    shrinkWrap: true,
                    children: [for (final n in list) _item(n)],
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _item(NotificationModel n) {
    return InkWell(
      onTap: () => controller.markRead(n.id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        // غير المقروء بيتظلل
        color: n.isRead
            ? Colors.transparent
            : AppColors.sand.withValues(alpha: 0.45),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.burgundy,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.receipt_long_outlined,
                  color: AppColors.cream, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n.title,
                      style: AppTextStyles.body
                          .copyWith(fontWeight: FontWeight.w700)),
                  Text(n.body, style: AppTextStyles.muted),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}