import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/history_viewmodel.dart';

class HistorySummaryBar extends StatelessWidget {
  const HistorySummaryBar({super.key, required this.vm, required this.isDark});

  final HistoryViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingXL),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.30),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          _CalorieBlock(vm: vm),

          const SizedBox(width: AppDimensions.spaceXL),

Container(
            width: 1,
            height: 72,
            color: AppColors.white.withValues(alpha: 0.25),
          ),

          const SizedBox(width: AppDimensions.spaceXL),

Expanded(child: _MacroGrid(vm: vm)),
        ],
      ),
    );
  }
}

class _CalorieBlock extends StatelessWidget {
  const _CalorieBlock({required this.vm});
  final HistoryViewModel vm;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Total',
          style: AppTextStyles.caption(
            color: AppColors.white.withValues(alpha: 0.75),
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXXS),
        Text(
          '${vm.totalCalories}',
          style: AppTextStyles.displayMedium(color: AppColors.white),
        ),
        Text(
          'kcal',
          style: AppTextStyles.bodySmall(
            color: AppColors.white.withValues(alpha: 0.75),
          ),
        ),
      ],
    );
  }
}

class _MacroGrid extends StatelessWidget {
  const _MacroGrid({required this.vm});
  final HistoryViewModel vm;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: _MacroChip(
                label: 'Protein',
                value: vm.totalProtein,
                color: AppColors.info,
              ),
            ),
            const SizedBox(width: AppDimensions.spaceSM),
            Expanded(
              child: _MacroChip(
                label: 'Carbs',
                value: vm.totalCarbs,
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spaceSM),
        Row(
          children: [
            Expanded(
              child: _MacroChip(
                label: 'Fat',
                value: vm.totalFat,
                color: AppColors.error,
              ),
            ),
            const SizedBox(width: AppDimensions.spaceSM),
            Expanded(
              child: _MacroChip(
                label: 'Water',
                value: vm.totalWater,
                unit: 'L',
                color: AppColors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MacroChip extends StatelessWidget {
  const _MacroChip({
    required this.label,
    required this.value,
    required this.color,
    this.unit = 'g',
  });

  final String label;
  final double value;
  final Color color;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spaceSM,
        vertical: AppDimensions.spaceXS,
      ),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTextStyles.caption(
              color: AppColors.white.withValues(alpha: 0.75),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXXS),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: _fmt(value),
                  style: AppTextStyles.labelMedium(color: color),
                ),
                TextSpan(
                  text: ' $unit',
                  style: AppTextStyles.caption(
                    color: AppColors.white.withValues(alpha: 0.65),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

static String _fmt(double v) {
    if (v == v.truncateToDouble()) return v.truncate().toString();
    return v.toStringAsFixed(1);
  }
}
