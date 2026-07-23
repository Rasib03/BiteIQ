import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../../../core/widgets/meal_card.dart';
import '../../../../core/widgets/section_header.dart';
import '../../viewmodel/home_viewmodel.dart';

class MealsSection extends StatelessWidget {
  const MealsSection({super.key});

  static const _mealConfig = [
    (
      icon: Icons.breakfast_dining_outlined,
      color: AppColors.secondary,
      bgColor: AppColors.secondaryLight,
    ),
    (
      icon: Icons.lunch_dining_outlined,
      color: AppColors.success,
      bgColor: AppColors.successLight,
    ),
    (
      icon: Icons.cookie_outlined,
      color: AppColors.warning,
      bgColor: AppColors.warningLight,
    ),
    (
      icon: Icons.dinner_dining_outlined,
      color: AppColors.info,
      bgColor: AppColors.infoLight,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<HomeViewModel>();

    return Obx(() {
      final meals = vm.meals;

      return Column(
        children: [
          SectionHeader(
            title: AppStrings.todaysMeals,
            actionLabel: AppStrings.seeAll,
            onAction: () => Get.toNamed('/history'),
          ),
          const SizedBox(height: AppDimensions.spaceMD),
          if (meals.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppDimensions.spaceXL,
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.no_meals_rounded,
                    size: AppDimensions.iconXL,
                    color: AppColors.grey400,
                  ),
                  const SizedBox(height: AppDimensions.spaceSM),
                  Text(
                    'No meals logged today yet.',
                    style: AppTextStyles.bodySmall(),
                  ),
                ],
              ),
            )
          else
            ...List.generate(meals.length, (i) {
              final meal = meals[i];
              final cfg = _mealConfig[i % _mealConfig.length];
              return Padding(
                padding: const EdgeInsets.only(bottom: AppDimensions.spaceMD),
                child: MealCard(
                  name: meal.name,
                  category: meal.category,
                  calories: meal.calories,
                  time: meal.formattedTime,
                  icon: cfg.icon,
                  iconColor: cfg.color,
                  iconBgColor: cfg.bgColor,
                ),
              );
            }),
        ],
      );
    });
  }
}
