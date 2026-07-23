import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../viewmodel/sign_up_viewmodel.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<SignUpViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: vm.nameController,
          focusNode: vm.nameFocusNode,
          labelText: AppStrings.fullNameLabel,
          hintText: AppStrings.fullNameHint,
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          validator: vm.validateName,
          prefixIcon: Icon(
            Icons.person_outline_rounded,
            size: AppDimensions.iconMD,
            color: isDark ? AppColors.grey500 : AppColors.grey400,
          ),
          onSubmitted: (_) =>
              FocusScope.of(context).requestFocus(vm.emailFocusNode),
        ),
        const SizedBox(height: AppDimensions.spaceXL),
        AppTextField(
          controller: vm.emailController,
          focusNode: vm.emailFocusNode,
          labelText: AppStrings.emailLabel,
          hintText: AppStrings.emailHint,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          validator: vm.validateEmail,
          prefixIcon: Icon(
            Icons.mail_outline_rounded,
            size: AppDimensions.iconMD,
            color: isDark ? AppColors.grey500 : AppColors.grey400,
          ),
          onSubmitted: (_) =>
              FocusScope.of(context).requestFocus(vm.passwordFocusNode),
        ),
        const SizedBox(height: AppDimensions.spaceXL),
        Obx(
          () => AppTextField(
            controller: vm.passwordController,
            focusNode: vm.passwordFocusNode,
            labelText: AppStrings.passwordLabel,
            hintText: AppStrings.passwordHint,
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.next,
            obscureText: !vm.isPasswordVisible,
            autofillHints: const [AutofillHints.newPassword],
            validator: vm.validatePassword,
            prefixIcon: Icon(
              Icons.lock_outline_rounded,
              size: AppDimensions.iconMD,
              color: isDark ? AppColors.grey500 : AppColors.grey400,
            ),
            suffixIcon: _PasswordToggleIcon(
              isVisible: vm.isPasswordVisible,
              onToggle: vm.togglePasswordVisibility,
            ),
            onSubmitted: (_) => FocusScope.of(
              context,
            ).requestFocus(vm.confirmPasswordFocusNode),
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXL),
        Obx(
          () => AppTextField(
            controller: vm.confirmPasswordController,
            focusNode: vm.confirmPasswordFocusNode,
            labelText: AppStrings.confirmPasswordLabel,
            hintText: AppStrings.confirmPasswordHint,
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
            obscureText: !vm.isConfirmPasswordVisible,
            validator: vm.validateConfirmPassword,
            prefixIcon: Icon(
              Icons.lock_outline_rounded,
              size: AppDimensions.iconMD,
              color: isDark ? AppColors.grey500 : AppColors.grey400,
            ),
            suffixIcon: _PasswordToggleIcon(
              isVisible: vm.isConfirmPasswordVisible,
              onToggle: vm.toggleConfirmPasswordVisibility,
            ),
            onSubmitted: (_) => vm.onSignUpPressed(),
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXXL),
        Obx(
          () => AppPrimaryButton(
            label: AppStrings.signUp,
            onPressed: vm.onSignUpPressed,
            isLoading: vm.isLoading,
          ),
        ),
      ],
    );
  }
}

class _PasswordToggleIcon extends StatelessWidget {
  const _PasswordToggleIcon({required this.isVisible, required this.onToggle});

  final bool isVisible;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      icon: Icon(
        isVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        size: AppDimensions.iconMD,
        color: isDark ? AppColors.grey500 : AppColors.grey400,
      ),
      onPressed: onToggle,
    );
  }
}
