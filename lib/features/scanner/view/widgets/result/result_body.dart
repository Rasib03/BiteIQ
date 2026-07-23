import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../app/app_dimensions.dart';
import '../../../../../app/app_text_styles.dart';
import '../../../../../data/models/nutrition_result_model.dart';
import '../../../viewmodel/scanner_viewmodel.dart';
import 'calories_hero.dart';
import 'details_card.dart';
import 'macro_breakdowncard.dart';
import 'result_header.dart';

class ResultBody extends StatelessWidget {
  const ResultBody({
    super.key,
    required this.vm,
    required this.result,
    required this.isDark,
  });

  final ScannerViewmodel vm;
  final NutritionResultModel result;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenPadding,
        vertical: AppDimensions.paddingXL,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          if (vm.pickedFile != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
              child: Image.file(
                vm.pickedFile!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          const SizedBox(height: AppDimensions.spaceXL),

ResultHeader(result: result, isDark: isDark),
          const SizedBox(height: AppDimensions.spaceXL),

CaloriesHero(result: result),
          const SizedBox(height: AppDimensions.spaceXL),

MacroBreakdownCard(result: result, isDark: isDark),
          const SizedBox(height: AppDimensions.spaceXL),

DetailsCard(result: result, isDark: isDark),
          const SizedBox(height: AppDimensions.spaceXXL),

Obx(
            () => SizedBox(
              height: AppDimensions.buttonHeight,
              child: ElevatedButton.icon(
                onPressed: vm.isLogging ? null : vm.confirmAndLog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: vm.isLogging
                      ? AppColors.grey300
                      : AppColors.primary,
                  foregroundColor: AppColors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.buttonRadius,
                    ),
                  ),
                ),
                icon: vm.isLogging
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      )
                    : const Icon(
                        Icons.add_circle_outline_rounded,
                        size: AppDimensions.iconDefault,
                      ),
                label: Text(
                  vm.isLogging ? 'Logging…' : 'Log This Meal',
                  style: AppTextStyles.buttonPrimary(),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceMD),

SizedBox(
            height: AppDimensions.buttonHeightSM,
            child: OutlinedButton.icon(
              onPressed: vm.reset,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.primary, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.buttonRadius,
                  ),
                ),
              ),
              icon: const Icon(
                Icons.refresh_rounded,
                color: AppColors.primary,
                size: AppDimensions.iconDefault,
              ),
              label: Text(
                'Scan Again',
                style: AppTextStyles.buttonSecondary(color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceHuge),
        ],
      ),
    );
  }
}
