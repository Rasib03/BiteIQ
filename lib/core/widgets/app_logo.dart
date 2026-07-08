import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../app/app_assets.dart';
import '../../app/app_colors.dart';
import '../../app/app_dimensions.dart';
import '../../app/app_strings.dart';
import '../../app/app_text_styles.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = AppDimensions.logoWidth,
    this.showWordmark = false,
  });

  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(AppAssets.logo, width: size, height: size),
        if (showWordmark) ...[
          const SizedBox(height: AppDimensions.spaceSM),
          Text(
            AppStrings.appName,
            style: AppTextStyles.headlineMedium(color: AppColors.primary),
          ),
        ],
      ],
    );
  }
}
