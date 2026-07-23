import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/profile_viewmodel.dart';

class GoalsCard extends StatelessWidget {
  const GoalsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ProfileViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(
      () => Container(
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
            _GoalRow(
              icon: Icons.flag_outlined,
              iconColor: AppColors.primary,
              iconBg: AppColors.primaryLight,
              label: AppStrings.currentGoal,
              value: vm.currentGoal,
              isDark: isDark,
            ),
            _divider(isDark),
            _GoalRow(
              icon: Icons.monitor_weight_outlined,
              iconColor: AppColors.secondary,
              iconBg: AppColors.secondaryLight,
              label: AppStrings.targetWeight,
              value: vm.targetWeight,
              isDark: isDark,
            ),
            _divider(isDark),
            _GoalRow(
              icon: Icons.local_fire_department_outlined,
              iconColor: AppColors.error,
              iconBg: AppColors.errorLight,
              label: AppStrings.dailyCalorieGoal,
              value: '${vm.dailyCalories} kcal',
              isDark: isDark,
            ),
            _divider(isDark),
            _GoalRow(
              icon: Icons.water_drop_outlined,
              iconColor: AppColors.info,
              iconBg: AppColors.infoLight,
              label: AppStrings.dailyWaterGoal,
              value: vm.dailyWaterGoal,
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider(bool isDark) => Divider(
    height: 1,
    color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
    indent: AppDimensions.paddingXL + 40 + AppDimensions.spaceMD,
  );
}

class _GoalRow extends StatelessWidget {
  const _GoalRow({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.label,
    required this.value,
    required this.isDark,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String label;
  final String value;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingXL,
        vertical: AppDimensions.paddingMD,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isDark ? iconColor.withValues(alpha: 0.15) : iconBg,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
            ),
            child: Icon(icon, color: iconColor, size: AppDimensions.iconSM),
          ),
          const SizedBox(width: AppDimensions.spaceMD),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.labelMedium(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
          ),
          Text(
            value,
            style: AppTextStyles.labelMedium(color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
