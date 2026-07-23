import 'package:bite_iq/app/app_colors.dart';
import 'package:bite_iq/app/app_dimensions.dart';
import 'package:bite_iq/app/app_text_styles.dart';
import 'package:flutter/material.dart';

class ScannerHero extends StatelessWidget {
  const ScannerHero({super.key, required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [
                  AppColors.primary.withValues(alpha: 0.2),
                  AppColors.primary.withValues(alpha: 0.05),
                ]
              : [AppColors.primaryLight, AppColors.lightBackground],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.primary.withValues(alpha: 0.15)
                      : AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
                ),
              ),
              const Icon(
                Icons.document_scanner_rounded,
                size: 56,
                color: AppColors.primary,
              ),

              ..._cornerBrackets(),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceMD),
          Text(
            'AI Food Scanner',
            style: AppTextStyles.labelLarge(color: AppColors.primary),
          ),
          const SizedBox(height: AppDimensions.spaceXS),
          Text(
            'Snap a photo to get instant nutrition facts',
            style: AppTextStyles.caption(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  static List<Widget> _cornerBrackets() {
    const size = 14.0;
    const thick = 2.5;
    const color = AppColors.primary;
    const offset = 26.0;

    Widget bracket(
      double top,
      double left,
      double? right,
      double? bottom,
      BorderRadius radius,
    ) {
      return Positioned(
        top: top,
        left: left,
        right: right,
        bottom: bottom,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            border: Border(
              top: bottom == null
                  ? const BorderSide(color: color, width: thick)
                  : BorderSide.none,
              bottom: bottom != null
                  ? const BorderSide(color: color, width: thick)
                  : BorderSide.none,
              left: right == null
                  ? const BorderSide(color: color, width: thick)
                  : BorderSide.none,
              right: right != null
                  ? const BorderSide(color: color, width: thick)
                  : BorderSide.none,
            ),
            borderRadius: radius,
          ),
        ),
      );
    }

    return [
      bracket(
        offset,
        offset,
        null,
        null,
        const BorderRadius.only(topLeft: Radius.circular(4)),
      ),
      bracket(
        offset,
        0,
        offset,
        null,
        const BorderRadius.only(topRight: Radius.circular(4)),
      ),
      bracket(
        0,
        offset,
        null,
        offset,
        const BorderRadius.only(bottomLeft: Radius.circular(4)),
      ),
      bracket(
        0,
        0,
        offset,
        offset,
        const BorderRadius.only(bottomRight: Radius.circular(4)),
      ),
    ];
  }
}
