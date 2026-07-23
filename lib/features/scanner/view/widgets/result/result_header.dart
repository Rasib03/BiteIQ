import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../app/app_dimensions.dart';
import '../../../../../app/app_text_styles.dart';
import '../../../../../data/models/nutrition_result_model.dart';

class ResultHeader extends StatelessWidget {
  const ResultHeader({super.key, required this.result, required this.isDark});

  final NutritionResultModel result;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.primary.withValues(alpha: 0.15)
                : AppColors.primaryLight,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
          ),
          child: const Icon(
            Icons.restaurant_rounded,
            color: AppColors.primary,
            size: AppDimensions.iconXL,
          ),
        ),
        const SizedBox(width: AppDimensions.spaceMD),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMD,
                  vertical: AppDimensions.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: _badgeBg(result.confidenceLabel),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_rounded,
                      color: _badgeColor(result.confidenceLabel),
                      size: 12,
                    ),
                    const SizedBox(width: AppDimensions.spaceXXS),
                    Text(
                      '${result.confidenceLabel} Confidence',
                      style: AppTextStyles.caption(
                        color: _badgeColor(result.confidenceLabel),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spaceXS),

Text(
                result.dishName,
                style: AppTextStyles.headlineMedium(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: AppDimensions.spaceXXS),

Text(
                '${result.servingGrams.toStringAsFixed(0)} g serving',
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
    );
  }

  static Color _badgeBg(String label) => switch (label) {
    'High' => AppColors.successLight,
    'Medium' => AppColors.warningLight,
    _ => AppColors.errorLight,
  };

  static Color _badgeColor(String label) => switch (label) {
    'High' => AppColors.success,
    'Medium' => AppColors.warning,
    _ => AppColors.error,
  };
}
