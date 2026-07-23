import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/home_viewmodel.dart';

class WeeklySummaryCard extends StatelessWidget {
  const WeeklySummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<HomeViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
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
      child: Obx(() {
        final days = vm.weekDays;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.weeklySummary,
              style: AppTextStyles.headlineSmall(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceXL),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: days
                  .map(
                    (d) => _DayBar(
                      day: d.label,
                      percentage: d.percentage,
                      isToday: d.isToday,
                      isDark: isDark,
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      }),
    );
  }
}

class _DayBar extends StatelessWidget {
  const _DayBar({
    required this.day,
    required this.percentage,
    required this.isToday,
    required this.isDark,
  });

  final String day;
  final double percentage;
  final bool isToday;
  final bool isDark;

  static const double maxBarHeight = 72.0;
  static const double minBarHeight = 6.0;

  @override
  Widget build(BuildContext context) {
    final barHeight = percentage > 0
        ? (minBarHeight + maxBarHeight * percentage)
        : minBarHeight;
    final barColor = isToday
        ? AppColors.primary
        : percentage > 0
        ? AppColors.primaryLight
        : (isDark ? AppColors.darkDivider : AppColors.grey200);
    final textColor = isToday
        ? AppColors.primary
        : isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (isToday)
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
        if (isToday) const SizedBox(height: AppDimensions.spaceXS),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          width: 28,
          height: barHeight,
          decoration: BoxDecoration(
            color: barColor,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXS),
        Text(day, style: AppTextStyles.labelSmall(color: textColor)),
      ],
    );
  }
}
