import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../viewmodel/forgot_password_viewmodel.dart';

class ForgotPasswordSuccessView extends StatelessWidget {
  const ForgotPasswordSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ForgotPasswordViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppDimensions.spaceHuge),
        Center(
          child: Container(
            width: AppDimensions.logoWidth,
            height: AppDimensions.logoWidth,
            decoration: BoxDecoration(
              color: AppColors.successLight,
              borderRadius: BorderRadius.circular(
                AppDimensions.logoWidth * 0.25,
              ),
            ),
            child: const Icon(
              Icons.mark_email_read_rounded,
              size: 40,
              color: AppColors.success,
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXXL),
        Text(
          AppStrings.resetLinkSent,
          style: AppTextStyles.headlineLarge(
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppDimensions.spaceSM),
        Text(
          AppStrings.checkYourEmail,
          style: AppTextStyles.bodyMedium(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppDimensions.spaceXXXL),
        AppPrimaryButton(
          label: AppStrings.backToSignIn,
          onPressed: vm.onBackToSignInPressed,
          icon: const Icon(
            Icons.arrow_back_rounded,
            size: AppDimensions.iconMD,
            color: AppColors.white,
          ),
        ),
        const SizedBox(height: AppDimensions.spaceLG),
        Center(
          child: TextButton(
            onPressed: vm.onTryDifferentEmailPressed,
            child: Text(
              'Try a different email',
              style: AppTextStyles.labelMedium(color: AppColors.primary),
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXXL),
      ],
    );
  }
}
