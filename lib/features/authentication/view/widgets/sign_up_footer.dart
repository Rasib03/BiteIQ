import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../app/app_assets.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../../../core/widgets/app_divider_with_label.dart';
import '../../../../core/widgets/app_outlined_button.dart';
import '../../viewmodel/sign_up_viewmodel.dart';

class SignUpFooter extends StatelessWidget {
  const SignUpFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<SignUpViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AppDividerWithLabel(label: AppStrings.orDivider),
        const SizedBox(height: AppDimensions.spaceXL),
        Obx(
          () => AppOutlinedButton(
            label: AppStrings.continueWithGoogle,
            onPressed: vm.onGoogleSignUpPressed,
            isLoading: vm.isGoogleLoading,
            backgroundColor: isDark ? AppColors.darkCard : AppColors.white,
            borderColor: isDark
                ? AppColors.darkDivider
                : AppColors.googleButtonBorder,
            textColor: isDark
                ? AppColors.textPrimaryDark
                : AppColors.googleButtonText,
            leadingIcon: _GoogleLogo(),
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXXL),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppStrings.alreadyHaveAccount,
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            GestureDetector(
              onTap: vm.onSignInPressed,
              child: Text(
                AppStrings.signIn,
                style: AppTextStyles.link(color: AppColors.primary),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GoogleLogo extends StatelessWidget {
  const _GoogleLogo();

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      AppAssets.googleLogo,
      width: AppDimensions.iconLG,
      height: AppDimensions.iconLG,
    );
  }
}
