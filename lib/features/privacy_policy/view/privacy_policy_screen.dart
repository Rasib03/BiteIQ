import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_strings.dart';
import '../../../app/app_text_styles.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final textSecondary = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.privacyPolicy,
          style: AppTextStyles.headlineSmall(color: textPrimary),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.screenPadding,
          vertical: AppDimensions.paddingXL,
        ),
        children: [
          // ── Header ────────────────────────────────────────────────────
          _PolicyHeader(
            isDark: isDark,
            textPrimary: textPrimary,
            textSecondary: textSecondary,
          ),

          const SizedBox(height: AppDimensions.spaceXXL),

          // ── Intro paragraph ───────────────────────────────────────────
          Text(
            'Your privacy is critically important to us. This Privacy Policy '
            'outlines how SystemTimes handles, stores, and protects your '
            'information when you use the BiteIQ mobile application.',
            style: AppTextStyles.bodyMedium(color: textSecondary),
          ),

          const SizedBox(height: AppDimensions.spaceXXL),

          // ── Section 1 ─────────────────────────────────────────────────
          _PolicySection(
            number: '1',
            title: 'Information Collection & Use',
            isDark: isDark,
            textPrimary: textPrimary,
            textSecondary: textSecondary,
            children: const [
              _PolicyPoint(
                heading: 'Account Information',
                body:
                    'When you log in, we store standard authentication '
                    'credentials securely via our centralized middleware to '
                    'identify your profile.',
              ),
              _PolicyPoint(
                heading: 'Health & Dietary Data',
                body:
                    'Any information you input—such as daily meal entries, '
                    'water tracking logs, and metric preferences—is saved '
                    'securely to your personal account profile so you can '
                    'view your progress over time.',
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spaceXL),

          // ── Section 2 ─────────────────────────────────────────────────
          _PolicySection(
            number: '2',
            title: 'Data Security & Storage',
            isDark: isDark,
            textPrimary: textPrimary,
            textSecondary: textSecondary,
            children: const [
              _PolicyPoint(
                body:
                    'We employ secure database architectures and strict '
                    'security filters to prevent unauthorized access, '
                    'alteration, or disclosure of your data. Your local app '
                    'state and offline configurations are cached securely on '
                    'your device using encrypted local memory.',
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spaceXL),

          // ── Section 3 ─────────────────────────────────────────────────
          _PolicySection(
            number: '3',
            title: 'Third-Party Services',
            isDark: isDark,
            textPrimary: textPrimary,
            textSecondary: textSecondary,
            children: const [
              _PolicyPoint(
                body:
                    'SystemTimes does not sell, trade, or rent your personal '
                    'identification information to third parties. We only '
                    'utilize industry-standard, secure backend cloud '
                    'infrastructure to safely store your synced application '
                    'data.',
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spaceXL),

          // ── Section 4 ─────────────────────────────────────────────────
          _PolicySection(
            number: '4',
            title: 'Your Consent & Data Deletion',
            isDark: isDark,
            textPrimary: textPrimary,
            textSecondary: textSecondary,
            children: const [
              _PolicyPoint(
                body:
                    'By utilizing the BiteIQ mobile application, you hereby '
                    'consent to our Privacy Policy and agree to its terms. '
                    'If you have questions regarding your data or wish to '
                    'request data deletion, please contact us directly at '
                    'rasib.dev03@gmail.com.',
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spaceXXL),

          // ── Footer ────────────────────────────────────────────────────
          Center(
            child: Text(
              '© 2026 SystemTimes. All rights reserved.',
              style: AppTextStyles.caption(color: textSecondary),
            ),
          ),

          const SizedBox(height: AppDimensions.spaceHuge),
        ],
      ),
    );
  }
}

// ─── Policy Header ────────────────────────────────────────────────────────────

class _PolicyHeader extends StatelessWidget {
  const _PolicyHeader({
    required this.isDark,
    required this.textPrimary,
    required this.textSecondary,
  });

  final bool isDark;
  final Color textPrimary;
  final Color textSecondary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingXL),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [
                  AppColors.warning.withValues(alpha: 0.2),
                  AppColors.warning.withValues(alpha: 0.05),
                ]
              : [AppColors.warningLight, AppColors.lightBackground],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: AppColors.warning.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.warning.withValues(alpha: 0.15)
                  : AppColors.warningLight,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
            ),
            child: const Icon(
              Icons.privacy_tip_outlined,
              color: AppColors.warning,
              size: AppDimensions.iconDefault,
            ),
          ),
          const SizedBox(width: AppDimensions.spaceMD),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Privacy Policy',
                  style: AppTextStyles.labelLarge(color: textPrimary),
                ),
                const SizedBox(height: AppDimensions.spaceXXS),
                Text(
                  'Last Updated: July 2026',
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

// ─── Policy Section ───────────────────────────────────────────────────────────

class _PolicySection extends StatelessWidget {
  const _PolicySection({
    required this.number,
    required this.title,
    required this.isDark,
    required this.textPrimary,
    required this.textSecondary,
    required this.children,
  });

  final String number;
  final String title;
  final bool isDark;
  final Color textPrimary;
  final Color textSecondary;
  final List<_PolicyPoint> children;

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? AppColors.darkCard : AppColors.lightSurface;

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section heading row
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.primary.withValues(alpha: 0.15)
                      : AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
                ),
                child: Center(
                  child: Text(
                    number,
                    style: AppTextStyles.labelSmall(color: AppColors.primary),
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.spaceSM),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.labelLarge(color: textPrimary),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spaceMD),

          // Body points
          ...children.map(
            (point) => _PolicyPointWidget(
              point: point,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Policy Point ─────────────────────────────────────────────────────────────

class _PolicyPoint {
  const _PolicyPoint({this.heading, required this.body});
  final String? heading;
  final String body;
}

class _PolicyPointWidget extends StatelessWidget {
  const _PolicyPointWidget({
    required this.point,
    required this.textPrimary,
    required this.textSecondary,
  });

  final _PolicyPoint point;
  final Color textPrimary;
  final Color textSecondary;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spaceMD),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.spaceSM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (point.heading != null) ...[
                  Text(
                    point.heading!,
                    style: AppTextStyles.labelMedium(color: textPrimary),
                  ),
                  const SizedBox(height: AppDimensions.spaceXXS),
                ],
                Text(
                  point.body,
                  style: AppTextStyles.bodySmall(color: textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
