import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/home_viewmodel.dart';

class WaterCard extends StatelessWidget {
  const WaterCard({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<HomeViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final percent = (vm.waterProgress * 100).toInt();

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
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.infoLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
              ),
              child: const Icon(
                Icons.water_drop_outlined,
                color: AppColors.info,
                size: AppDimensions.iconLG,
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMD),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${vm.waterConsumed.toStringAsFixed(1)}L / ${vm.waterGoal.toStringAsFixed(1)}L',
                        style: AppTextStyles.headlineSmall(
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimaryLight,
                        ),
                      ),
                      Text(
                        '$percent%',
                        style: AppTextStyles.labelMedium(color: AppColors.info),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spaceXS),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusFull,
                    ),
                    child: LinearProgressIndicator(
                      value: vm.waterProgress,
                      minHeight: 8,
                      backgroundColor: isDark
                          ? AppColors.darkDivider
                          : AppColors.grey200,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.info,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spaceSM),
                  Text(
                    '${(vm.waterGoal - vm.waterConsumed).clamp(0, vm.waterGoal).toStringAsFixed(1)}L more to reach goal',
                    style: AppTextStyles.caption(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMD),
            GestureDetector(
              onTap: () => vm.addWater(0.25),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMD,
                  vertical: AppDimensions.paddingSM,
                ),
                decoration: BoxDecoration(
                  color: AppColors.info,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                ),
                child: Text(
                  AppStrings.addWater,
                  style: AppTextStyles.labelSmall(color: AppColors.white),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
