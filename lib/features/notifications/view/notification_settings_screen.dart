import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_text_styles.dart';
import '../viewmodel/notification_settings_viewmodel.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final vm = Get.find<NotificationSettingsViewModel>();

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          'Notification Settings',
          style: AppTextStyles.headlineSmall(
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.screenPadding,
          vertical: AppDimensions.paddingXL,
        ),
        children: [
          _SectionLabel('Reminders', isDark: isDark),
          const SizedBox(height: AppDimensions.spaceMD),
          Obx(
            () => _SettingsCard(
              isDark: isDark,
              children: [
                _NotifTile(
                  icon: Icons.restaurant_outlined,
                  iconColor: AppColors.secondary,
                  iconBg: AppColors.secondaryLight,
                  title: 'Meal Reminders',
                  subtitle: 'Breakfast · Lunch · Snack · Dinner',
                  value: vm.mealsEnabled.value,
                  onChanged: vm.toggleMeals,
                  isDark: isDark,
                ),
                _divider(isDark),
                _NotifTile(
                  icon: Icons.water_drop_outlined,
                  iconColor: AppColors.info,
                  iconBg: AppColors.infoLight,
                  title: 'Water Reminders',
                  subtitle: 'Every 2 hours, 8 AM – 8 PM',
                  value: vm.waterEnabled.value,
                  onChanged: vm.toggleWater,
                  isDark: isDark,
                ),
                _divider(isDark),
                _NotifTile(
                  icon: Icons.bar_chart_rounded,
                  iconColor: AppColors.primary,
                  iconBg: AppColors.primaryLight,
                  title: 'Daily Summary',
                  subtitle: 'Nightly recap at 9 PM',
                  value: vm.summaryEnabled.value,
                  onChanged: vm.toggleSummary,
                  isDark: isDark,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXL),
          _SectionLabel('Alerts', isDark: isDark),
          const SizedBox(height: AppDimensions.spaceMD),
          Obx(
            () => _SettingsCard(
              isDark: isDark,
              children: [
                _NotifTile(
                  icon: Icons.emoji_events_outlined,
                  iconColor: AppColors.success,
                  iconBg: AppColors.successLight,
                  title: 'Goal Reached Alerts',
                  subtitle: 'When you hit your calorie, protein or water goal',
                  value: vm.goalsEnabled.value,
                  onChanged: vm.toggleGoals,
                  isDark: isDark,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXXL),

          Obx(() {
            final anyOn =
                vm.mealsEnabled.value ||
                vm.waterEnabled.value ||
                vm.summaryEnabled.value ||
                vm.goalsEnabled.value;
            if (!anyOn) return const SizedBox.shrink();
            return TextButton(
              onPressed: vm.disableAll,
              child: Text(
                'Turn off all notifications',
                style: AppTextStyles.labelMedium(color: AppColors.error),
              ),
            );
          }),
        ],
      ),
    );
  }

  static Widget _divider(bool isDark) => Divider(
    height: 1,
    color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
    indent: AppDimensions.paddingDefault + 40 + AppDimensions.spaceMD,
  );
}

class _NotifTile extends StatelessWidget {
  const _NotifTile({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    required this.isDark,
  });
  final IconData icon;
  final Color iconColor, iconBg;
  final String title, subtitle;
  final bool value, isDark;
  final void Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppDimensions.spaceSM,
        horizontal: AppDimensions.paddingDefault,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
            ),
            child: Icon(icon, color: iconColor, size: AppDimensions.iconSM),
          ),
          const SizedBox(width: AppDimensions.spaceMD),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.labelMedium(
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                ),
                Text(
                  subtitle,
                  style: AppTextStyles.caption(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.isDark, required this.children});
  final bool isDark;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: isDark ? AppColors.darkCard : AppColors.lightSurface,
      borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
      boxShadow: isDark
          ? null
          : [
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
    ),
    child: Column(children: children),
  );
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text, {required this.isDark});
  final String text;
  final bool isDark;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTextStyles.headlineSmall(
      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
    ),
  );
}
