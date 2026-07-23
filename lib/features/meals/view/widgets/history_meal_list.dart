import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_text_styles.dart';
import '../../../../core/widgets/meal_card.dart';
import '../../../../data/models/meal_entry_model.dart';
import '../../viewmodel/history_viewmodel.dart';

class HistoryMealList extends StatelessWidget {
  const HistoryMealList({super.key, required this.vm, required this.isDark});

  final HistoryViewModel vm;
  final bool isDark;

static const _groups = [
    _GroupConfig(
      key: 'breakfast',
      label: 'Breakfast',
      icon: Icons.breakfast_dining_outlined,
      color: AppColors.secondary,
      bgColor: AppColors.secondaryLight,
    ),
    _GroupConfig(
      key: 'lunch',
      label: 'Lunch',
      icon: Icons.lunch_dining_outlined,
      color: AppColors.success,
      bgColor: AppColors.successLight,
    ),
    _GroupConfig(
      key: 'snack',
      label: 'Snack',
      icon: Icons.cookie_outlined,
      color: AppColors.warning,
      bgColor: AppColors.warningLight,
    ),
    _GroupConfig(
      key: 'dinner',
      label: 'Dinner',
      icon: Icons.dinner_dining_outlined,
      color: AppColors.info,
      bgColor: AppColors.infoLight,
    ),
    _GroupConfig(
      key: '__other__',
      label: 'Other',
      icon: Icons.restaurant_outlined,
      color: AppColors.grey600,
      bgColor: AppColors.grey100,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final meals = vm.meals;

final buckets = <String, List<MealEntryModel>>{
      for (final g in _groups) g.key: [],
    };

    for (final meal in meals) {
      final cat = meal.category.toLowerCase();
      if (buckets.containsKey(cat)) {
        buckets[cat]!.add(meal);
      } else {
        buckets['__other__']!.add(meal);
      }
    }

final sections = <Widget>[];
    for (final group in _groups) {
      final items = buckets[group.key]!;
      if (items.isEmpty) continue;

      sections.add(
        _GroupHeader(label: group.label, count: items.length, isDark: isDark),
      );
      sections.add(const SizedBox(height: AppDimensions.spaceMD));

      for (final meal in items) {
        sections.add(
          MealCard(
            name: meal.name,
            category: meal.category,
            calories: meal.calories,
            time: meal.formattedTime,
            icon: group.icon,
            iconColor: group.color,
            iconBgColor: group.bgColor,
          ),
        );
        sections.add(const SizedBox(height: AppDimensions.spaceMD));
      }

      sections.add(const SizedBox(height: AppDimensions.spaceXS));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: sections,
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({
    required this.label,
    required this.count,
    required this.isDark,
  });

  final String label;
  final int count;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final textPrimary = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final textSecondary = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    return Row(
      children: [
        Text(label, style: AppTextStyles.labelLarge(color: textPrimary)),
        const SizedBox(width: AppDimensions.spaceSM),
        Container(
          width: 4,
          height: 4,
          decoration: const BoxDecoration(
            color: AppColors.grey400,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppDimensions.spaceSM),
        Text(
          '$count ${count == 1 ? 'item' : 'items'}',
          style: AppTextStyles.caption(color: textSecondary),
        ),
      ],
    );
  }
}

class _GroupConfig {
  const _GroupConfig({
    required this.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  final String key;
  final String label;
  final IconData icon;
  final Color color;
  final Color bgColor;
}
