import 'package:flutter/material.dart';
import '../../app/app_colors.dart';
import '../../app/app_dimensions.dart';
import '../../app/app_text_styles.dart';

/// A horizontal divider with a centred text label.
/// Used for "OR" separators between sign-in methods.
class AppDividerWithLabel extends StatelessWidget {
  const AppDividerWithLabel({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dividerColor = isDark
        ? AppColors.darkDivider
        : AppColors.lightDivider;

    return Row(
      children: [
        Expanded(
          child: Divider(
            color: dividerColor,
            thickness: AppDimensions.dividerThickness,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingDefault,
          ),
          child: Text(
            label,
            style: AppTextStyles.labelSmall(
              color: isDark ? AppColors.textSecondaryDark : AppColors.grey500,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: dividerColor,
            thickness: AppDimensions.dividerThickness,
          ),
        ),
      ],
    );
  }
}
