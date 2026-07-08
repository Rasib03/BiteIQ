import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../core/widgets/macro_progress_bar.dart';
import '../../viewmodel/home_viewmodel.dart';

class MacrosCard extends StatelessWidget {
  const MacrosCard({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<HomeViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(
      () => Container(
        padding: const EdgeInsets.all(AppDimensions.paddingXL),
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
        child: Column(
          children: [
            MacroProgressBar(
              label: AppStrings.protein,
              current: vm.proteinCurrent,
              target: vm.proteinTarget,
              unit: 'g',
              color: AppColors.info,
            ),
            const SizedBox(height: AppDimensions.spaceLG),
            MacroProgressBar(
              label: AppStrings.carbs,
              current: vm.carbsCurrent,
              target: vm.carbsTarget,
              unit: 'g',
              color: AppColors.secondary,
            ),
            const SizedBox(height: AppDimensions.spaceLG),
            MacroProgressBar(
              label: AppStrings.fat,
              current: vm.fatCurrent,
              target: vm.fatTarget,
              unit: 'g',
              color: AppColors.error,
            ),
          ],
        ),
      ),
    );
  }
}
