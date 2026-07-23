import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_strings.dart';
import '../../../app/app_text_styles.dart';
import '../../../app/route_names.dart';
import '../../../core/widgets/section_header.dart';
import 'widgets/achievements_card.dart';
import 'widgets/goals_card.dart';
import 'widgets/health_summary_card.dart';
import 'widgets/profile_account_section.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_settings_section.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.profile,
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const ProfileHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.screenPadding,
                vertical: AppDimensions.paddingXL,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(title: AppStrings.healthSummary),
                  const SizedBox(height: AppDimensions.spaceMD),
                  const HealthSummaryCard(),
                  const SizedBox(height: AppDimensions.spaceXL),
                  SectionHeader(
                    title: AppStrings.myGoals,
                    actionLabel: 'Edit',
                    onAction: () => Get.toNamed(Routes.goals),
                  ),
                  const SizedBox(height: AppDimensions.spaceMD),
                  const GoalsCard(),
                  const SizedBox(height: AppDimensions.spaceXL),
                  SectionHeader(title: AppStrings.achievements),
                  const SizedBox(height: AppDimensions.spaceMD),
                  const AchievementsCard(),
                  const SizedBox(height: AppDimensions.spaceXL),
                  SectionHeader(title: AppStrings.settings),
                  const SizedBox(height: AppDimensions.spaceMD),
                  const ProfileSettingsSection(),
                  const SizedBox(height: AppDimensions.spaceXL),
                  const ProfileAccountSection(),
                  const SizedBox(height: AppDimensions.spaceHuge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
