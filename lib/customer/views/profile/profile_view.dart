import 'package:bookaholic/core/constants/app_colors.dart';
import 'package:bookaholic/core/constants/app_strings.dart';
import 'package:bookaholic/core/constants/app_text_styles.dart';
import 'package:bookaholic/core/models/user_model.dart';
import 'package:bookaholic/core/utils/snackbar_helper.dart';
import 'package:bookaholic/core/widgets/lang_toggle.dart';
import 'package:bookaholic/customer/controllers/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AccountController>();

    return SafeArea(
      child: Obx(() {
        if (c.loading.value && c.user.value == null) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.burgundy));
        }
        final u = c.user.value;
        if (u == null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(c.error.value ?? '', style: AppTextStyles.muted),
                TextButton(onPressed: c.load, child: Text(AppStrings.retry.tr)),
              ],
            ),
          );
        }

        return RefreshIndicator(
          color: AppColors.burgundy,
          onRefresh: () => c.load(silent: true),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Text(AppStrings.accTitle.tr, style: AppTextStyles.h2),
              const SizedBox(height: 18),
              _ProfileCard(user: u),
              const SizedBox(height: 14),

              _Tile(
                icon: Icons.edit_outlined,
                label: AppStrings.accEdit.tr,
                onTap: () => _openEdit(c, u),
              ),
              const SizedBox(height: 10),
              _Tile(
                icon: Icons.language_rounded,
                label: AppStrings.accLanguage.tr,
                trailing: const LangToggle(),
              ),
              const SizedBox(height: 10),
              _Tile(
                icon: Icons.logout_rounded,
                label: AppStrings.accLogout.tr,
                danger: true,
                onTap: () => _confirmLogout(c),
              ),
            ],
          ),
        );
      }),
    );
  }

  void _openEdit(AccountController c, UserModel u) {
    Get.bottomSheet(
      _EditSheet(user: u),
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    );
  }

  void _confirmLogout(AccountController c) {
    Get.dialog(AlertDialog(
      backgroundColor: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(AppStrings.accLogoutTitle.tr, style: AppTextStyles.title),
      content: Text(AppStrings.accLogoutBody.tr, style: AppTextStyles.muted),
      actions: [
        TextButton(
            onPressed: () => Get.back(), child: Text(AppStrings.accCancel.tr)),
        TextButton(
          onPressed: () {
            Get.back();
            c.logout();
          },
          child: Text(AppStrings.accLogout.tr,
              style: const TextStyle(color: AppColors.error)),
        ),
      ],
    ));
  }
}

// ───────── بطاقة بيانات المستخدم ─────────
class _ProfileCard extends StatelessWidget {
  final UserModel user;
  const _ProfileCard({required this.user});

  @override
  Widget build(BuildContext context) {
    final initial =
        user.fullName.isNotEmpty ? user.fullName.characters.first : '?';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: AppColors.burgundy,
            child: Text(initial,
                style: AppTextStyles.h2.copyWith(color: AppColors.cream)),
          ),
          const SizedBox(height: 12),
          Text(user.fullName,
              textAlign: TextAlign.center,
              style: AppTextStyles.title),
          const SizedBox(height: 4),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(user.phoneNu, style: AppTextStyles.muted),
          ),
          if ((user.address ?? '').isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on_outlined,
                    size: 16, color: AppColors.burgundy),
                const SizedBox(width: 4),
                Flexible(
                    child: Text(user.address!, style: AppTextStyles.muted)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ───────── صف خيار ─────────
class _Tile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool danger;

  const _Tile({
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = danger ? AppColors.error : AppColors.burgundy;
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 12),
              Expanded(
                child: Text(label,
                    style: AppTextStyles.body.copyWith(
                        fontWeight: FontWeight.w700,
                        color: danger ? AppColors.error : null)),
              ),
              trailing ??
                  (onTap != null && !danger
                      ? const Icon(Icons.chevron_right_rounded,
                          color: AppColors.border)
                      : const SizedBox()),
            ],
          ),
        ),
      ),
    );
  }
}

// ───────── نافذة تعديل البيانات ─────────
class _EditSheet extends StatefulWidget {
  final UserModel user;
  const _EditSheet({required this.user});

  @override
  State<_EditSheet> createState() => _EditSheetState();
}

class _EditSheetState extends State<_EditSheet> {
  final AccountController c = Get.find<AccountController>();
  late final TextEditingController _name =
      TextEditingController(text: widget.user.fullName);
  late final TextEditingController _address =
      TextEditingController(text: widget.user.address ?? '');
  String? _nameError;

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) {
      setState(() => _nameError = AppStrings.accNameRequired.tr);
      return;
    }
    final ok = await c.save(
        fullName: _name.text.trim(), address: _address.text.trim());
    if (ok) {
      Get.back();
      AppSnack.info(AppStrings.accSaved.tr);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.accEdit.tr, style: AppTextStyles.title),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            onChanged: (_) => setState(() => _nameError = null),
            decoration: InputDecoration(
              labelText: AppStrings.accFullName.tr,
              errorText: _nameError,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _address,
            decoration: InputDecoration(
              labelText: AppStrings.accAddress.tr,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 18),
          Obx(() => SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.burgundy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: c.saving.value ? null : _save,
                  child: c.saving.value
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                              strokeWidth: 2.4, color: Colors.white))
                      : Text(AppStrings.accSave.tr),
                ),
              )),
        ],
      ),
    );
  }
}