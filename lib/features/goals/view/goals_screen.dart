import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_text_styles.dart';
import '../../../core/widgets/app_primary_button.dart';
import '../viewmodel/goals_viewmodel.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<GoalsViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          'My Goals',
          style: AppTextStyles.headlineSmall(
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (vm.isLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPadding,
            vertical: AppDimensions.paddingXL,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              _SectionLabel('What\'s your goal?', isDark: isDark),
              const SizedBox(height: AppDimensions.spaceMD),
              _GoalSelector(vm: vm, isDark: isDark),
              const SizedBox(height: AppDimensions.spaceXL),

_SectionLabel('Nutrition Targets', isDark: isDark),
              const SizedBox(height: AppDimensions.spaceMD),
              _InputCard(
                label: 'Daily Calorie Goal',
                hint: 'e.g. 2000',
                unit: 'kcal',
                controller: vm.calorieGoalCtrl,
                icon: Icons.local_fire_department_outlined,
                color: AppColors.primary,
                isDark: isDark,
              ),
              const SizedBox(height: AppDimensions.spaceMD),
              _InputCard(
                label: 'Daily Water Goal',
                hint: 'e.g. 3.0',
                unit: 'L',
                controller: vm.waterGoalCtrl,
                icon: Icons.water_drop_outlined,
                color: AppColors.info,
                isDark: isDark,
              ),
              const SizedBox(height: AppDimensions.spaceMD),
              _InputCard(
                label: 'Target Weight',
                hint: 'e.g. 70',
                unit: 'kg',
                controller: vm.targetWeightCtrl,
                icon: Icons.monitor_weight_outlined,
                color: AppColors.secondary,
                isDark: isDark,
              ),
              const SizedBox(height: AppDimensions.spaceXXL),

Obx(
                () => AppPrimaryButton(
                  label: 'Save Goals',
                  isLoading: vm.isSaving,
                  onPressed: vm.save,
                ),
              ),
              const SizedBox(height: AppDimensions.spaceHuge),
            ],
          ),
        );
      }),
    );
  }
}

class _GoalSelector extends StatelessWidget {
  const _GoalSelector({required this.vm, required this.isDark});
  final GoalsViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        children: GoalsViewModel.goals.map((g) {
          final selected = vm.selectedGoal == g;
          return Expanded(
            child: GestureDetector(
              onTap: () => vm.selectGoal(g),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spaceXXS,
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: AppDimensions.spaceMD,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.primary
                      : (isDark ? AppColors.darkCard : AppColors.lightSurface),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
                  border: Border.all(
                    color: selected
                        ? AppColors.primary
                        : AppColors.primary.withValues(alpha: 0.25),
                    width: 1,
                  ),
                ),
                child: Text(
                  g,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.labelSmall(
                    color: selected
                        ? AppColors.white
                        : (isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _InputCard extends StatelessWidget {
  const _InputCard({
    required this.label,
    required this.hint,
    required this.unit,
    required this.controller,
    required this.icon,
    required this.color,
    required this.isDark,
  });
  final String label, hint, unit;
  final TextEditingController controller;
  final IconData icon;
  final Color color;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final textPrimary = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingDefault),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
            ),
            child: Icon(icon, color: color, size: AppDimensions.iconSM),
          ),
          const SizedBox(width: AppDimensions.spaceMD),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.caption(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
                TextField(
                  controller: controller,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  style: AppTextStyles.labelLarge(color: textPrimary),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: AppTextStyles.inputHint(),
                    suffixText: unit,
                    suffixStyle: AppTextStyles.caption(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text, {required this.isDark});
  final String text;
  final bool isDark;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTextStyles.headlineSmall(
      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
    ),
  );
}
