import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_text_styles.dart';

class HistoryEmpty extends StatelessWidget {
  const HistoryEmpty({
    super.key,
    required this.isDark,
    required this.selectedDate,
  });

  final bool isDark;
  final DateTime selectedDate;

  @override
  Widget build(BuildContext context) {
    final textPrimary = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final textSecondary = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    final isToday = _isToday(selectedDate);
    final subtitle = isToday
        ? 'no_meals_today_hint'.tr
        : 'no_meals_date_hint'.tr;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spaceXXXL,
          vertical: AppDimensions.spaceHuge,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.restaurant_menu_rounded,
                size: AppDimensions.iconXL * 1.5,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: AppDimensions.spaceXL),

Text(
              'no_meals_logged'.tr,
              style: AppTextStyles.headlineSmall(color: textPrimary),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppDimensions.spaceSM),

Text(
              subtitle,
              style: AppTextStyles.bodyMedium(color: textSecondary),
              textAlign: TextAlign.center,
            ),

            if (isToday) ...[
              const SizedBox(height: AppDimensions.spaceXL),

_LogMealChip(isDark: isDark),
            ],
          ],
        ),
      ),
    );
  }

  static bool _isToday(DateTime d) {
    final now = DateTime.now();
    return d.year == now.year && d.month == now.month && d.day == now.day;
  }
}

class _LogMealChip extends StatelessWidget {
  const _LogMealChip({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed('/log-meal'),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spaceXL,
          vertical: AppDimensions.spaceMD,
        ),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        ),
        child: Text(
          'log_a_meal'.tr,
          style: AppTextStyles.labelMedium(color: AppColors.white),
        ),
      ),
    );
  }
}
