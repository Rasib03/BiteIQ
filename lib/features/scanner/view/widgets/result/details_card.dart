import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../app/app_dimensions.dart';
import '../../../../../app/app_text_styles.dart';
import '../../../../../data/models/nutrition_result_model.dart';
import '../detail_row.dart';

class DetailsCard extends StatelessWidget {
  const DetailsCard({super.key, required this.result, required this.isDark});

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
                Icons.info_outline_rounded,
                color: AppColors.primary,
                size: AppDimensions.iconSM,
              ),
              const SizedBox(width: AppDimensions.spaceSM),
              Text(
                'Details',
                style: AppTextStyles.labelLarge(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceMD),

DetailRow(
            label: 'Serving Size',
            value: '${result.servingGrams.toStringAsFixed(0)} g',
            isDark: isDark,
          ),
          DetailRow(
            label: 'AI Confidence',
            value: result.confidenceLabel,
            isDark: isDark,
          ),
          DetailRow(
            label: 'Analysed by',
            value: 'Gemini 2.0 Flash',
            isDark: isDark,
            isLast: true,
          ),
        ],
      ),
    );
  }
}
