import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../viewmodel/forgot_password_viewmodel.dart';

class ForgotPasswordInputView extends StatelessWidget {
  const ForgotPasswordInputView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ForgotPasswordViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Form(
      key: vm.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppDimensions.spaceXXXL),
          Center(
            child: Container(
              width: AppDimensions.logoWidth,
              height: AppDimensions.logoWidth,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(
                  AppDimensions.logoWidth * 0.25,
                ),
              ),
              child: const Icon(
                Icons.lock_reset_rounded,
                size: 40,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXXL),
          Text(
            AppStrings.forgotPasswordHeading,
            style: AppTextStyles.headlineLarge(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.spaceSM),
          Text(
            AppStrings.forgotPasswordSubtitle,
            style: AppTextStyles.bodyMedium(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.spaceXXXL),
          AppTextField(
            controller: vm.emailController,
            focusNode: vm.emailFocusNode,
            labelText: AppStrings.emailLabel,
            hintText: AppStrings.emailHint,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.email],
            validator: vm.validateEmail,
            prefixIcon: Icon(
              Icons.mail_outline_rounded,
              size: AppDimensions.iconMD,
              color: isDark ? AppColors.grey500 : AppColors.grey400,
            ),
            onSubmitted: (_) => vm.onSendResetLinkPressed(),
          ),
          const SizedBox(height: AppDimensions.spaceXXL),
          Obx(
            () => AppPrimaryButton(
              label: AppStrings.sendResetLink,
              onPressed: vm.onSendResetLinkPressed,
              isLoading: vm.isLoading,
            ),
          ),
          const SizedBox(height: AppDimensions.spaceLG),
          Center(
            child: TextButton.icon(
              onPressed: vm.onBackToSignInPressed,
              icon: const Icon(
                Icons.arrow_back_rounded,
                size: AppDimensions.iconSM,
                color: AppColors.primary,
              ),
              label: Text(
                AppStrings.backToSignIn,
                style: AppTextStyles.labelMedium(color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXXL),
        ],
      ),
    );
  }
}
