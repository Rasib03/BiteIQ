import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_strings.dart';
import '../../../app/app_text_styles.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  static const _faqs = <_FaqItem>[
    _FaqItem(
      question: 'How do I change the app theme manually?',
      answer:
          'Go to your Profile settings, locate the "Dark Mode" tile, and '
          'toggle the switch to flip instantly between light and dark '
          'backgrounds.',
    ),
    _FaqItem(
      question: 'Will I lose my data if I close the application?',
      answer:
          'No. BiteIQ utilizes secure centralized authentication and '
          'synchronized real-time state management to ensure your daily logs '
          'are safe and persistent.',
    ),
    _FaqItem(
      question: 'How do I adjust my meal or water alert timings?',
      answer:
          'Tap on "Notification Settings" inside your profile screen to '
          'customize your push notification preferences.',
    ),
  ];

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
          'help_title'.tr,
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
            // ── Hero banner ───────────────────────────────────────────────
            _HeroBanner(
              isDark: isDark,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
            ),

            const SizedBox(height: AppDimensions.spaceXXL),

            // ── FAQ Section label ─────────────────────────────────────────
            Row(
              children: [
                const Icon(
                  Icons.help_outline_rounded,
                  color: AppColors.success,
                  size: AppDimensions.iconSM,
                ),
                const SizedBox(width: AppDimensions.spaceSM),
                Text(
                  'Frequently Asked Questions',
                  style: AppTextStyles.labelLarge(color: textPrimary),
                ),
              ],
            ),

            const SizedBox(height: AppDimensions.spaceMD),

            // ── FAQ Accordion ─────────────────────────────────────────────
            _FaqAccordion(
              items: _faqs,
              isDark: isDark,
              cardColor: cardColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
            ),

            const SizedBox(height: AppDimensions.spaceXXL),

            // ── Contact Support Card ──────────────────────────────────────
            _ContactSupportCard(
              isDark: isDark,
              cardColor: cardColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
            ),

            const SizedBox(height: AppDimensions.spaceHuge),
          ],
        ),
      ),
    );
  }
}

// ─── Hero Banner ──────────────────────────────────────────────────────────────

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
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
                  AppColors.success.withValues(alpha: 0.2),
                  AppColors.success.withValues(alpha: 0.05),
                ]
              : [AppColors.successLight, AppColors.lightBackground],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: AppColors.success.withValues(alpha: 0.2),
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
                  ? AppColors.success.withValues(alpha: 0.15)
                  : AppColors.successLight,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
            ),
            child: const Icon(
              Icons.support_agent_rounded,
              color: AppColors.success,
              size: AppDimensions.iconDefault,
            ),
          ),
          const SizedBox(width: AppDimensions.spaceMD),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'help_hero_heading'.tr,
                  style: AppTextStyles.labelLarge(color: textPrimary),
                ),
                const SizedBox(height: AppDimensions.spaceXXS),
                Text(
                  'help_hero_subtitle'.tr,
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

// ─── FAQ Accordion ────────────────────────────────────────────────────────────

class _FaqAccordion extends StatelessWidget {
  const _FaqAccordion({
    required this.items,
    required this.isDark,
    required this.cardColor,
    required this.textPrimary,
    required this.textSecondary,
  });

  final List<_FaqItem> items;
  final bool isDark;
  final Color cardColor;
  final Color textPrimary;
  final Color textSecondary;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        child: Column(
          children: List.generate(items.length, (i) {
            final item = items[i];
            final isLast = i == items.length - 1;
            return Column(
              children: [
                Theme(
                  data: Theme.of(
                    context,
                  ).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingDefault,
                      vertical: AppDimensions.paddingXS,
                    ),
                    childrenPadding: const EdgeInsets.only(
                      left: AppDimensions.paddingDefault,
                      right: AppDimensions.paddingDefault,
                      bottom: AppDimensions.paddingDefault,
                    ),
                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                    leading: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.success.withValues(alpha: 0.15)
                            : AppColors.successLight,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusSM,
                        ),
                      ),
                      child: const Icon(
                        Icons.quiz_outlined,
                        color: AppColors.success,
                        size: AppDimensions.iconXS + 2,
                      ),
                    ),
                    title: Text(
                      item.question,
                      style: AppTextStyles.labelMedium(color: textPrimary),
                    ),
                    iconColor: AppColors.success,
                    collapsedIconColor: isDark
                        ? AppColors.grey500
                        : AppColors.grey400,
                    children: [
                      Text(
                        item.answer,
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                    ],
                  ),
                ),
                if (!isLast)
                  Divider(
                    height: 1,
                    color: isDark
                        ? AppColors.darkDivider
                        : AppColors.lightDivider,
                    indent: AppDimensions.paddingDefault,
                    endIndent: AppDimensions.paddingDefault,
                  ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─── Contact Support Card ─────────────────────────────────────────────────────

class _ContactSupportCard extends StatelessWidget {
  const _ContactSupportCard({
    required this.isDark,
    required this.cardColor,
    required this.textPrimary,
    required this.textSecondary,
  });

  final bool isDark;
  final Color cardColor;
  final Color textPrimary;
  final Color textSecondary;

  static const _email = 'rasib.dev03@gmail.com';

  void _launchEmail(BuildContext context) {
    // url_launcher is not in pubspec; use a snackbar as graceful fallback.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Email us at $_email'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingXL),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.mail_outline_rounded,
                color: AppColors.primary,
                size: AppDimensions.iconSM,
              ),
              const SizedBox(width: AppDimensions.spaceSM),
              Text(
                'Contact Support',
                style: AppTextStyles.labelLarge(color: textPrimary),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceMD),
          Text(
            'Still having trouble or want to report a bug? The team at '
            'SystemTimes is here to help you optimize your experience.',
            style: AppTextStyles.bodySmall(color: textSecondary),
          ),
          const SizedBox(height: AppDimensions.spaceMD),

          // Email row
          _InfoChip(
            icon: Icons.alternate_email_rounded,
            label: 'Email Support',
            value: _email,
            iconColor: AppColors.info,
            isDark: isDark,
            textSecondary: textSecondary,
            textPrimary: textPrimary,
          ),
          const SizedBox(height: AppDimensions.spaceSM),
          _InfoChip(
            icon: Icons.access_time_rounded,
            label: 'Response Time',
            value: '24 – 48 hours',
            iconColor: AppColors.secondary,
            isDark: isDark,
            textSecondary: textSecondary,
            textPrimary: textPrimary,
          ),

          const SizedBox(height: AppDimensions.spaceLG),

          // Email button
          SizedBox(
            height: AppDimensions.buttonHeightSM,
            child: ElevatedButton.icon(
              onPressed: () => _launchEmail(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.buttonRadius,
                  ),
                ),
                elevation: 0,
              ),
              icon: const Icon(Icons.send_rounded, size: AppDimensions.iconSM),
              label: Text('Send Email', style: AppTextStyles.buttonPrimary()),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
    required this.isDark,
    required this.textSecondary,
    required this.textPrimary,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;
  final bool isDark;
  final Color textSecondary;
  final Color textPrimary;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: AppDimensions.iconXS + 2),
        const SizedBox(width: AppDimensions.spaceSM),
        Text('$label: ', style: AppTextStyles.caption(color: textSecondary)),
        Flexible(
          child: Text(
            value,
            style: AppTextStyles.labelSmall(color: textPrimary),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

// ─── Data class ───────────────────────────────────────────────────────────────

class _FaqItem {
  const _FaqItem({required this.question, required this.answer});
  final String question;
  final String answer;
}
