import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/theme_controller.dart';
import '../../../../core/widgets/settings_tile.dart';
import '../../viewmodel/profile_viewmodel.dart';

class ProfileSettingsSection extends StatelessWidget {
  const ProfileSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ProfileViewModel>();
    final themeCtrl = Get.find<ThemeController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        children: [
          SettingsTile(
            icon: Icons.person_outline_rounded,
            title: AppStrings.personalInfo,
            subtitle: 'Name, gender, date of birth',
            onTap: vm.onPersonalInfoTapped,
          ),
          _divider(isDark),
          SettingsTile(
            icon: Icons.notifications_outlined,
            title: AppStrings.notificationSettings,
            subtitle: 'Meal reminders, water alerts',
            iconColor: AppColors.secondary,
            iconBgColor: AppColors.secondaryLight,
            onTap: vm.onNotificationsTapped,
          ),
          _divider(isDark),
          Obx(
            () => SettingsTile(
              icon: Icons.dark_mode_outlined,
              title: AppStrings.darkMode,
              iconColor: AppColors.grey700,
              iconBgColor: AppColors.grey200,
              trailing: Switch(
                value: themeCtrl.isDark,
                onChanged: (_) => themeCtrl.toggle(),
                activeColor: AppColors.primary,
              ),
            ),
          ),
          _divider(isDark),
          SettingsTile(
            icon: Icons.language_outlined,
            title: AppStrings.language,
            subtitle: 'English',
            iconColor: AppColors.info,
            iconBgColor: AppColors.infoLight,
            onTap: vm.onLanguageTapped,
          ),
          _divider(isDark),
          SettingsTile(
            icon: Icons.privacy_tip_outlined,
            title: AppStrings.privacyPolicy,
            iconColor: AppColors.warning,
            iconBgColor: AppColors.warningLight,
            onTap: vm.onPrivacyPolicyTapped,
          ),
          _divider(isDark),
          SettingsTile(
            icon: Icons.help_outline_rounded,
            title: AppStrings.helpSupport,
            iconColor: AppColors.success,
            iconBgColor: AppColors.successLight,
            onTap: vm.onHelpSupportTapped,
          ),
          _divider(isDark),
          SettingsTile(
            icon: Icons.info_outline_rounded,
            title: AppStrings.aboutBiteIQ,
            iconColor: AppColors.primary,
            iconBgColor: AppColors.primaryLight,
            onTap: vm.onAboutTapped,
          ),
        ],
      ),
    );
  }

  Widget _divider(bool isDark) => Divider(
    height: 1,
    color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
    indent: AppDimensions.paddingDefault + 40 + AppDimensions.spaceMD,
  );
}
