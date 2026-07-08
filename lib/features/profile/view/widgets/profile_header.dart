import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/profile_viewmodel.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ProfileViewModel>();

    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.paddingXXL,
          horizontal: AppDimensions.screenPadding,
        ),
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(AppDimensions.radiusXXL),
          ),
        ),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.white.withValues(alpha: 0.25),
                  child: Text(
                    vm.avatarInitials,
                    style: AppTextStyles.displayMedium(color: AppColors.white),
                  ),
                ),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withValues(alpha: 0.1),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: AppColors.primary,
                    size: AppDimensions.iconSM,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spaceMD),
            Text(
              vm.userName,
              style: AppTextStyles.headlineMedium(color: AppColors.white),
            ),
            const SizedBox(height: AppDimensions.spaceXS),
            Text(
              vm.userEmail,
              style: AppTextStyles.bodySmall(
                color: AppColors.white.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: AppDimensions.spaceLG),
            GestureDetector(
              onTap: vm.onEditProfileTapped,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingXL,
                  vertical: AppDimensions.paddingSM,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                  border: Border.all(
                    color: AppColors.white.withValues(alpha: 0.5),
                  ),
                ),
                child: Text(
                  AppStrings.editProfile,
                  style: AppTextStyles.labelMedium(color: AppColors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
