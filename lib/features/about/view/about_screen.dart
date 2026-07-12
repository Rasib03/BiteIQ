import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../app/app_assets.dart';
import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_strings.dart';
import '../../../app/app_text_styles.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final textSecondary = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;
    final cardColor = isDark ? AppColors.darkCard : AppColors.lightSurface;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.aboutBiteIQ,
          style: AppTextStyles.headlineSmall(color: textPrimary),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.screenPadding,
          vertical: AppDimensions.paddingXL,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Hero / Logo Block ─────────────────────────────────────────
            _LogoHero(
              isDark: isDark,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
            ),

            const SizedBox(height: AppDimensions.spaceXXL),

            // ── App Overview ─────────────────────────────────────────────
            _SectionCard(
              isDark: isDark,
              cardColor: cardColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _CardHeader(
                    icon: Icons.info_outline_rounded,
                    label: 'App Overview',
                    isDark: isDark,
                    textPrimary: textPrimary,
                  ),
                  const SizedBox(height: AppDimensions.spaceMD),
                  Text(
                    'Welcome to BiteIQ—your intelligent companion for smarter, '
                    'healthier nutrition. BiteIQ is designed to take the '
                    'guesswork out of your daily diet by helping you track your '
                    'meals, monitor your hydration, and understand your '
                    'nutritional habits with absolute clarity. Our mission is to '
                    'empower you to reach your fitness goals, build sustainable '
                    'routines, and make informed choices every single time you '
                    'take a bite.',
                    style: AppTextStyles.bodyMedium(color: textSecondary),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spaceXL),

            // ── Key Features ─────────────────────────────────────────────
            _SectionCard(
              isDark: isDark,
              cardColor: cardColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _CardHeader(
                    icon: Icons.star_outline_rounded,
                    label: 'Key Features',
                    isDark: isDark,
                    textPrimary: textPrimary,
                  ),
                  const SizedBox(height: AppDimensions.spaceMD),
                  _FeatureRow(
                    icon: Icons.restaurant_menu_rounded,
                    iconColor: AppColors.primary,
                    iconBg: AppColors.primaryLight,
                    title: 'Intelligent Meal Tracking',
                    subtitle:
                        'Log your daily meals effortlessly and track '
                        'macro/micronutrient distributions.',
                    isDark: isDark,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  _Divider(isDark: isDark),
                  _FeatureRow(
                    icon: Icons.notifications_active_outlined,
                    iconColor: AppColors.secondary,
                    iconBg: AppColors.secondaryLight,
                    title: 'Smart Reminders',
                    subtitle:
                        'Timely alerts ensure you never miss a meal or '
                        'forget to hit your daily water intake goals.',
                    isDark: isDark,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  _Divider(isDark: isDark),
                  _FeatureRow(
                    icon: Icons.dark_mode_outlined,
                    iconColor: AppColors.grey700,
                    iconBg: AppColors.grey200,
                    title: 'Adaptive Theme Support',
                    subtitle:
                        'Fully optimized for both Light and Dark modes to '
                        'stay easy on your eyes at any time of day.',
                    isDark: isDark,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spaceXL),

            // ── Version Info ──────────────────────────────────────────────
            _SectionCard(
              isDark: isDark,
              cardColor: cardColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _CardHeader(
                    icon: Icons.build_circle_outlined,
                    label: 'Version Information',
                    isDark: isDark,
                    textPrimary: textPrimary,
                  ),
                  const SizedBox(height: AppDimensions.spaceMD),
                  _InfoRow(
                    label: 'App Name',
                    value: AppStrings.appName,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  const SizedBox(height: AppDimensions.spaceSM),
                  _InfoRow(
                    label: 'Version',
                    value: '1.0.0 (Build 100)',
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  const SizedBox(height: AppDimensions.spaceSM),
                  _InfoRow(
                    label: 'Platform',
                    value: 'Flutter — iOS & Android',
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spaceXXL),

            // ── Footer ────────────────────────────────────────────────────
            Text(
              'Designed and developed with passion by SystemTimes.',
              textAlign: TextAlign.center,
              style: AppTextStyles.caption(color: textSecondary),
            ),

            const SizedBox(height: AppDimensions.spaceHuge),
          ],
        ),
      ),
    );
  }
}

// ─── Sub-widgets ──────────────────────────────────────────────────────────────

class _LogoHero extends StatelessWidget {
  const _LogoHero({
    required this.isDark,
    required this.textPrimary,
    required this.textSecondary,
  });

  final bool isDark;
  final Color textPrimary;
  final Color textSecondary;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.primary.withValues(alpha: 0.15)
                : AppColors.primaryLight,
            borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Center(
            child: SvgPicture.asset(
              AppAssets.logo,
              width: 56,
              height: 56,
              colorFilter: const ColorFilter.mode(
                AppColors.primary,
                BlendMode.srcIn,
              ),
              placeholderBuilder: (_) => const Icon(
                Icons.eco_rounded,
                color: AppColors.primary,
                size: 48,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.spaceMD),
        Text(
          AppStrings.appName,
          style: AppTextStyles.headlineMedium(color: textPrimary),
        ),
        const SizedBox(height: AppDimensions.spaceXS),
        Text(
          AppStrings.appTagline,
          style: AppTextStyles.bodySmall(color: textSecondary),
        ),
        const SizedBox(height: AppDimensions.spaceXS),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMD,
            vertical: AppDimensions.paddingXS,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
          ),
          child: Text(
            'v1.0.0',
            style: AppTextStyles.labelSmall(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.isDark,
    required this.cardColor,
    required this.child,
  });

  final bool isDark;
  final Color cardColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingDefault),
      decoration: BoxDecoration(
        color: cardColor,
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
      child: child,
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader({
    required this.icon,
    required this.label,
    required this.isDark,
    required this.textPrimary,
  });

  final IconData icon;
  final String label;
  final bool isDark;
  final Color textPrimary;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: AppDimensions.iconSM),
        const SizedBox(width: AppDimensions.spaceSM),
        Text(label, style: AppTextStyles.labelLarge(color: textPrimary)),
      ],
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.isDark,
    required this.textPrimary,
    required this.textSecondary,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String subtitle;
  final bool isDark;
  final Color textPrimary;
  final Color textSecondary;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceMD),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isDark ? iconColor.withValues(alpha: 0.15) : iconBg,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
            ),
            child: Icon(icon, color: iconColor, size: AppDimensions.iconSM),
          ),
          const SizedBox(width: AppDimensions.spaceMD),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.labelMedium(color: textPrimary),
                ),
                const SizedBox(height: AppDimensions.spaceXXS),
                Text(
                  subtitle,
                  style: AppTextStyles.caption(color: textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    required this.textPrimary,
    required this.textSecondary,
  });

  final String label;
  final String value;
  final Color textPrimary;
  final Color textSecondary;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySmall(color: textSecondary)),
        Text(value, style: AppTextStyles.labelMedium(color: textPrimary)),
      ],
    );
  }
}
