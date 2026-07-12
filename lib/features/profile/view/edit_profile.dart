import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_text_styles.dart';
import '../viewmodel/edit_profile_viewmodel.dart';
import '../viewmodel/profile_viewmodel.dart';

class EditProfile extends GetView<EditProfileViewModel> {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<EditProfileViewModel>();
    final profileVm = Get.find<ProfileViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit Profile',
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
        actions: [
          Obx(
            () => vm.isLoading
                ? const Padding(
                    padding: EdgeInsets.only(
                      right: AppDimensions.paddingDefault,
                    ),
                    child: Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  )
                : Padding(
                    padding: EdgeInsets.only(right: AppDimensions.space),
                    child: TextButton(
                      onPressed: vm.onSavePressed,
                      child: Text(
                        'Save',
                        style: AppTextStyles.labelLarge(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
      body: Form(
        key: vm.formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPadding,
            vertical: AppDimensions.paddingXL,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _AvatarSection(profileVm: profileVm),
              const SizedBox(height: AppDimensions.spaceXXL),
              _SectionCard(
                title: 'Personal Info',
                isDark: isDark,
                children: [
                  _FormField(
                    controller: vm.nameController,
                    label: 'Full Name',
                    hint: 'John Doe',
                    icon: Icons.person_outline_rounded,
                    keyboardType: TextInputType.name,
                    validator: vm.validateName,
                    isDark: isDark,
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spaceXL),
              _SectionCard(
                title: 'Body Measurements',
                isDark: isDark,
                children: [
                  _FormField(
                    controller: vm.heightController,
                    label: 'Height',
                    hint: 'e.g. 175',
                    unit: 'cm',
                    icon: Icons.height_rounded,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: false,
                    ),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: (v) => vm.validatePositiveNumber(v, 'height'),
                    isDark: isDark,
                  ),
                  const SizedBox(height: AppDimensions.spaceXL),
                  _FormField(
                    controller: vm.weightController,
                    label: 'Current Weight',
                    hint: 'e.g. 74',
                    unit: 'kg',
                    icon: Icons.monitor_weight_outlined,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (v) => vm.validatePositiveNumber(v, 'weight'),
                    isDark: isDark,
                  ),
                  const SizedBox(height: AppDimensions.spaceXL),
                  _FormField(
                    controller: vm.targetWeightController,
                    label: 'Target Weight',
                    hint: 'e.g. 68',
                    unit: 'kg',
                    icon: Icons.flag_outlined,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (v) =>
                        vm.validatePositiveNumber(v, 'target weight'),
                    isDark: isDark,
                  ),
                  const SizedBox(height: AppDimensions.spaceXL),
                  _GenderDropdown(vm: vm, isDark: isDark),
                ],
              ),
              const SizedBox(height: AppDimensions.spaceXL),
              _SectionCard(
                title: 'Goals & Nutrition',
                isDark: isDark,
                children: [
                  _GoalDropdown(vm: vm, isDark: isDark),
                  const SizedBox(height: AppDimensions.spaceXL),
                  _FormField(
                    controller: vm.calorieGoalController,
                    label: 'Daily Calorie Goal',
                    hint: 'e.g. 2000',
                    unit: 'kcal',
                    icon: Icons.local_fire_department_outlined,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: vm.validateCalorieGoal,
                    isDark: isDark,
                  ),
                  const SizedBox(height: AppDimensions.spaceXL),
                  _FormField(
                    controller: vm.waterGoalController,
                    label: 'Daily Water Goal',
                    hint: 'e.g. 3.0',
                    unit: 'L',
                    icon: Icons.water_drop_outlined,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: vm.validateWaterGoal,
                    isDark: isDark,
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spaceXXXL),
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: AppDimensions.buttonHeight,
                  child: ElevatedButton(
                    onPressed: vm.isLoading ? null : vm.onSavePressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: vm.isLoading
                          ? AppColors.grey300
                          : AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.buttonRadius,
                        ),
                      ),
                    ),
                    child: vm.isLoading
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: AppColors.white,
                            ),
                          )
                        : Text(
                            'Save Changes',
                            style: AppTextStyles.buttonPrimary(),
                          ),
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.spaceXXL),
            ],
          ),
        ),
      ),
    );
  }
}

class _AvatarSection extends StatelessWidget {
  const _AvatarSection({required this.profileVm});

  final ProfileViewModel profileVm;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Center(
        child: Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: 52,
              backgroundColor: AppColors.primaryLight,
              child: Text(
                profileVm.avatarInitials,
                style: AppTextStyles.displayMedium(color: AppColors.primary),
              ),
            ),
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 2),
              ),
              child: const Icon(
                Icons.camera_alt_outlined,
                color: AppColors.white,
                size: AppDimensions.iconSM,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.isDark,
    required this.children,
  });

  final String title;
  final bool isDark;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.labelLarge(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
        const SizedBox(height: AppDimensions.spaceMD),
        Container(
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ],
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    required this.isDark,
    this.unit,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final String? unit;
  final IconData icon;
  final bool isDark;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.inputLabel(
            color: isDark ? AppColors.textSecondaryDark : AppColors.grey600,
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXS),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          validator: validator,
          textInputAction: TextInputAction.next,
          style: AppTextStyles.inputText(
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.inputHint(
              color: isDark ? AppColors.grey600 : AppColors.grey400,
            ),
            prefixIcon: Icon(
              icon,
              size: AppDimensions.iconMD,
              color: isDark ? AppColors.grey500 : AppColors.grey400,
            ),
            suffixText: unit,
            suffixStyle: AppTextStyles.labelSmall(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
        ),
      ],
    );
  }
}

class _GoalDropdown extends StatelessWidget {
  const _GoalDropdown({required this.vm, required this.isDark});

  final EditProfileViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Current Goal',
          style: AppTextStyles.inputLabel(
            color: isDark ? AppColors.textSecondaryDark : AppColors.grey600,
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXS),
        Obx(
          () => DropdownButtonFormField<String>(
            value: vm.selectedGoal,
            onChanged: vm.setGoal,
            style: AppTextStyles.inputText(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
            dropdownColor: isDark ? AppColors.darkCard : AppColors.lightSurface,
            decoration: InputDecoration(
              prefixIcon: Icon(
                Icons.flag_outlined,
                size: AppDimensions.iconMD,
                color: isDark ? AppColors.grey500 : AppColors.grey400,
              ),
            ),
            items: EditProfileViewModel.goalOptions
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _GenderDropdown extends StatelessWidget {
  const _GenderDropdown({required this.vm, required this.isDark});

  final EditProfileViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Gender',
          style: AppTextStyles.inputLabel(
            color: isDark ? AppColors.textSecondaryDark : AppColors.grey600,
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXS),
        Obx(
          () => DropdownButtonFormField<String>(
            value: vm.selectedGender,
            onChanged: vm.setGender,
            style: AppTextStyles.inputText(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
            dropdownColor: isDark ? AppColors.darkCard : AppColors.lightSurface,
            decoration: InputDecoration(
              prefixIcon: Icon(
                Icons.flag_outlined,
                size: AppDimensions.iconMD,
                color: isDark ? AppColors.grey500 : AppColors.grey400,
              ),
            ),
            items: EditProfileViewModel.genderOptions
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
          ),
        ),
      ],
    );
  }
}
