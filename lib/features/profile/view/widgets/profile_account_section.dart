import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/profile_viewmodel.dart';

class ProfileAccountSection extends StatelessWidget {
  const ProfileAccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ProfileViewModel>();

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: AppDimensions.buttonHeight,
          child: OutlinedButton.icon(
            onPressed: vm.onLogoutTapped,
            icon: const Icon(Icons.logout_rounded, color: AppColors.primary),
            label: Text(
              AppStrings.logout,
              style: AppTextStyles.buttonSecondary(color: AppColors.primary),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.primary, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.spaceMD),
        SizedBox(
          width: double.infinity,
          height: AppDimensions.buttonHeight,
          child: OutlinedButton.icon(
            onPressed: vm.onDeleteAccountTapped,
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: AppColors.error,
            ),
            label: Text(
              AppStrings.deleteAccount,
              style: AppTextStyles.buttonSecondary(color: AppColors.error),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.error, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
