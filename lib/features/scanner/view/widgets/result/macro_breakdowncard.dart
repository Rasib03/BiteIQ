import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../app/app_dimensions.dart';
import '../../../../../app/app_text_styles.dart';
import '../../../../../data/models/nutrition_result_model.dart';
import 'macro_bar.dart';

class MacroBreakdownCard extends StatelessWidget {
  const MacroBreakdownCard({
    super.key,
    required this.result,
    required this.isDark,
  });

  final NutritionResultModel result;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? AppColors.darkCard : AppColors.lightSurface;

    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingDefault),
      decoration: BoxDecoration(
        color: cardColor,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              const Icon(
                Icons.bar_chart_rounded,
                color: AppColors.primary,
                size: AppDimensions.iconSM,
              ),
              const SizedBox(width: AppDimensions.spaceSM),
              Text(
                'Macronutrients',
                style: AppTextStyles.labelLarge(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceLG),

MacroBar(
            label: 'Protein',
            value: result.totalProtein,
            max: 60,
            unit: 'g',
            color: AppColors.info,
            isDark: isDark,
          ),
          const SizedBox(height: AppDimensions.spaceMD),
          MacroBar(
            label: 'Carbs',
            value: result.totalCarbs,
            max: 80,
            unit: 'g',
            color: AppColors.secondary,
            isDark: isDark,
          ),
          const SizedBox(height: AppDimensions.spaceMD),
          MacroBar(
            label: 'Fat',
            value: result.totalFat,
            max: 40,
            unit: 'g',
            color: AppColors.error,
            isDark: isDark,
          ),
        ],
      ),
    );
  }
}
