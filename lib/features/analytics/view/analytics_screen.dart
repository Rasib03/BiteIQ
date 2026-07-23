import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_text_styles.dart';
import '../viewmodel/analytics_viewmodel.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<AnalyticsViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          'Analytics',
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
      body: Obx(() {
        if (vm.isLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: vm.refresh,
          child: ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.screenPadding,
              vertical: AppDimensions.paddingXL,
            ),
            children: [

              Text(
                'This Week',
                style: AppTextStyles.headlineMedium(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: AppDimensions.spaceXL),

_CalorieBarChart(vm: vm, isDark: isDark),
              const SizedBox(height: AppDimensions.spaceXL),

_SectionLabel('Weekly Averages', isDark: isDark),
              const SizedBox(height: AppDimensions.spaceMD),
              _AverageGrid(vm: vm, isDark: isDark),
              const SizedBox(height: AppDimensions.spaceXL),

_SectionLabel('Goal Consistency', isDark: isDark),
              const SizedBox(height: AppDimensions.spaceMD),
              _GoalConsistencyCard(vm: vm, isDark: isDark),
              const SizedBox(height: AppDimensions.spaceHuge),
            ],
          ),
        );
      }),
    );
  }
}

class _CalorieBarChart extends StatelessWidget {
  const _CalorieBarChart({required this.vm, required this.isDark});
  final AnalyticsViewModel vm;
  final bool isDark;

  static const double _maxBarH = 140.0;

  @override
  Widget build(BuildContext context) {
    final days = vm.weekDays;
    final maxCal = days.map((d) => d.calories).fold(0, (a, b) => a > b ? a : b);
    final peak = maxCal < 1 ? 1 : maxCal;

    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingXL),
      decoration: _cardDecor(isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Calories',
            style: AppTextStyles.labelLarge(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXXS),
          Text(
            'Daily intake this week',
            style: AppTextStyles.caption(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXL),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: days.map((d) {
              final frac = d.calories / peak;
              final barH = _maxBarH * frac;
              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (d.calories > 0)
                    Text(
                      '${d.calories}',
                      style: AppTextStyles.caption(
                        color: d.isToday
                            ? AppColors.primary
                            : isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                  const SizedBox(height: AppDimensions.spaceXXS),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    width: 28,
                    height: barH < 6 ? 6 : barH,
                    decoration: BoxDecoration(
                      color: d.isToday
                          ? AppColors.primary
                          : d.calories > 0
                          ? AppColors.primary.withValues(alpha: 0.35)
                          : (isDark
                                ? AppColors.darkDivider
                                : AppColors.grey200),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusSM,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spaceSM),
                  Text(
                    d.label,
                    style: AppTextStyles.caption(
                      color: d.isToday
                          ? AppColors.primary
                          : isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _AverageGrid extends StatelessWidget {
  const _AverageGrid({required this.vm, required this.isDark});
  final AnalyticsViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: AppDimensions.spaceMD,
      crossAxisSpacing: AppDimensions.spaceMD,
      childAspectRatio: 1.6,
      children: [
        _AvgTile(
          label: 'Avg Calories',
          value: '${vm.avgCalories}',
          unit: 'kcal',
          color: AppColors.primary,
          bgColor: AppColors.primaryLight,
          icon: Icons.local_fire_department_outlined,
          isDark: isDark,
        ),
        _AvgTile(
          label: 'Avg Protein',
          value: vm.avgProtein.toStringAsFixed(1),
          unit: 'g',
          color: AppColors.info,
          bgColor: AppColors.infoLight,
          icon: Icons.fitness_center_outlined,
          isDark: isDark,
        ),
        _AvgTile(
          label: 'Avg Carbs',
          value: vm.avgCarbs.toStringAsFixed(1),
          unit: 'g',
          color: AppColors.secondary,
          bgColor: AppColors.secondaryLight,
          icon: Icons.grain_outlined,
          isDark: isDark,
        ),
        _AvgTile(
          label: 'Avg Fat',
          value: vm.avgFat.toStringAsFixed(1),
          unit: 'g',
          color: AppColors.error,
          bgColor: AppColors.errorLight,
          icon: Icons.opacity_outlined,
          isDark: isDark,
        ),
      ],
    );
  }
}

class _AvgTile extends StatelessWidget {
  const _AvgTile({
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
    required this.bgColor,
    required this.icon,
    required this.isDark,
  });
  final String label, value, unit;
  final Color color, bgColor;
  final IconData icon;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingMD),
      decoration: _cardDecor(isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.spaceXS),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
                ),
                child: Icon(icon, size: 14, color: color),
              ),
              const SizedBox(width: AppDimensions.spaceSM),
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.caption(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceSM),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: AppTextStyles.headlineSmall(color: color),
                ),
                TextSpan(
                  text: ' $unit',
                  style: AppTextStyles.caption(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalConsistencyCard extends StatelessWidget {
  const _GoalConsistencyCard({required this.vm, required this.isDark});
  final AnalyticsViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final pct = (vm.weeklyGoalHitRate * 100).round();
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingXL),
      decoration: _cardDecor(isDark),
      child: Row(
        children: [

          SizedBox(
            width: 72,
            height: 72,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: vm.weeklyGoalHitRate,
                  strokeWidth: 8,
                  backgroundColor: isDark
                      ? AppColors.darkDivider
                      : AppColors.grey200,
                  valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                ),
                Text(
                  '$pct%',
                  style: AppTextStyles.labelLarge(color: AppColors.primary),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppDimensions.spaceXL),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Days on Track',
                  style: AppTextStyles.labelLarge(
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceXXS),
                Text(
                  'You hit ≥80 % of your calorie goal on $pct % of days this week.',
                  style: AppTextStyles.bodySmall(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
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

BoxDecoration _cardDecor(bool isDark) => BoxDecoration(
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
);
