import 'package:bite_iq/app/app_colors.dart';
import 'package:bite_iq/app/app_dimensions.dart';
import 'package:bite_iq/app/app_text_styles.dart';
import 'package:flutter/material.dart';

class TipCard extends StatelessWidget {
  const TipCard({super.key, required this.isDark});
  final bool isDark;

  static const _tips = [
    (icon: Icons.wb_sunny_outlined, text: 'Good lighting improves accuracy'),
    (icon: Icons.center_focus_strong, text: 'Keep the food centred in frame'),
    (icon: Icons.no_drinks_outlined, text: 'Avoid blurry or angled shots'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingDefault),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.lightbulb_outline_rounded,
                color: AppColors.secondary,
                size: AppDimensions.iconSM,
              ),
              const SizedBox(width: AppDimensions.spaceSM),
              Text(
                'Tips for best results',
                style: AppTextStyles.labelLarge(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceMD),
          ..._tips.map(
            (t) => Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.spaceSM),
              child: Row(
                children: [
                  Icon(
                    t.icon,
                    size: AppDimensions.iconSM,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.grey500,
                  ),
                  const SizedBox(width: AppDimensions.spaceSM),
                  Text(
                    t.text,
                    style: AppTextStyles.bodySmall(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
