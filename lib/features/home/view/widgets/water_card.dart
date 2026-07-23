import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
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
                        '${_fmt(vm.waterConsumed)}L / ${_fmt(vm.waterGoal)}L',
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
                    '${_fmt((vm.waterGoal - vm.waterConsumed).clamp(0, vm.waterGoal))}L more to reach goal',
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
                  shape: BoxShape.circle,
                  color: AppColors.info,
                ),
                child: Icon(Icons.add, color: AppColors.white),
              ),
            ),
          ],
        ),
      );
    });
  }
}

String _fmt(double v) {
  final rounded = (v * 100).round() / 100;
  if (rounded == rounded.truncateToDouble()) {
    return rounded.truncate().toString();
  }
  final s = rounded.toStringAsFixed(2);
  return s.endsWith('0') ? s.substring(0, s.length - 1) : s;
}
