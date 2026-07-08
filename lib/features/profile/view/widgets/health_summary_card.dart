import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../viewmodel/profile_viewmodel.dart';

class HealthSummaryCard extends StatelessWidget {
  const HealthSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ProfileViewModel>();

    return Obx(
      () => GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: AppDimensions.spaceMD,
        mainAxisSpacing: AppDimensions.spaceMD,
        childAspectRatio: 1.35,
        children: [
          StatCard(
            label: AppStrings.height,
            value: vm.height,
            unit: 'cm',
            icon: Icons.height_rounded,
            iconColor: AppColors.info,
            iconBgColor: AppColors.infoLight,
          ),
          StatCard(
            label: AppStrings.weight,
            value: vm.weight,
            unit: 'kg',
            icon: Icons.monitor_weight_outlined,
            iconColor: AppColors.secondary,
            iconBgColor: AppColors.secondaryLight,
          ),
          StatCard(
            label: '${AppStrings.bmi} · ${vm.bmiLabel}',
            value: vm.bmi,
            unit: '',
            icon: Icons.favorite_border_rounded,
            iconColor: AppColors.success,
            iconBgColor: AppColors.successLight,
          ),
          StatCard(
            label: AppStrings.dailyCalorieGoal,
            value: '${vm.dailyCalorieGoal}',
            unit: 'kcal',
            icon: Icons.local_fire_department_outlined,
            iconColor: AppColors.error,
            iconBgColor: AppColors.errorLight,
          ),
        ],
      ),
    );
  }
}
