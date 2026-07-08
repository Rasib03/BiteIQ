import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/profile_viewmodel.dart';

class AchievementsCard extends StatelessWidget {
  const AchievementsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ProfileViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(
      () => Container(
        padding: const EdgeInsets.all(AppDimensions.paddingXL),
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _AchievementItem(
              icon: Icons.local_fire_department_rounded,
              value: '${vm.currentStreak}',
              label: AppStrings.currentStreak,
              color: AppColors.secondary,
              isDark: isDark,
            ),
            _VerticalDivider(isDark: isDark),
            _AchievementItem(
              icon: Icons.restaurant_menu_rounded,
              value: '${vm.mealsLogged}',
              label: AppStrings.mealsLogged,
              color: AppColors.success,
              isDark: isDark,
            ),
            _VerticalDivider(isDark: isDark),
            _AchievementItem(
              icon: Icons.water_drop_rounded,
              value: '${vm.waterGoalsDone}',
              label: AppStrings.waterCompletion,
              color: AppColors.info,
              isDark: isDark,
            ),
            _VerticalDivider(isDark: isDark),
            _AchievementItem(
              icon: Icons.bolt_rounded,
              value: '${(vm.totalCaloriesTracked / 1000).toStringAsFixed(0)}k',
              label: AppStrings.totalCalories,
              color: AppColors.error,
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementItem extends StatelessWidget {
  const _AchievementItem({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
    required this.isDark,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isDark
                ? color.withValues(alpha: 0.15)
                : color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: AppDimensions.iconMD),
        ),
        const SizedBox(height: AppDimensions.spaceXS),
        Text(
          value,
          style: AppTextStyles.headlineSmall(
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
        ),
        Text(
          label,
          style: AppTextStyles.caption(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 60,
      color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
    );
  }
}
