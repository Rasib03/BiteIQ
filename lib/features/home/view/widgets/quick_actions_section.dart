import 'package:flutter/material.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../core/widgets/quick_action_card.dart';
import '../../../../core/widgets/section_header.dart';

class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});

  static const _actions = [
    (
      label: AppStrings.scanMeal,
      icon: Icons.document_scanner_outlined,
      gradient: LinearGradient(
        colors: [Color(0xFF4CAF7D), Color(0xFF388E5E)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    (
      label: AppStrings.mealHistory,
      icon: Icons.history_rounded,
      gradient: LinearGradient(
        colors: [Color(0xFFFFA726), Color(0xFFF57C00)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    (
      label: AppStrings.nutritionAnalytics,
      icon: Icons.bar_chart_rounded,
      gradient: LinearGradient(
        colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    (
      label: AppStrings.waterTracker,
      icon: Icons.water_drop_outlined,
      gradient: LinearGradient(
        colors: [Color(0xFF26C6DA), Color(0xFF00838F)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionHeader(title: AppStrings.quickActions),
        const SizedBox(height: AppDimensions.spaceMD),
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: AppDimensions.spaceMD,
          mainAxisSpacing: AppDimensions.spaceMD,
          childAspectRatio: 0.78,
          children: _actions
              .map(
                (a) => QuickActionCard(
                  label: a.label,
                  icon: a.icon,
                  gradient: a.gradient,
                  onTap: () {},
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
