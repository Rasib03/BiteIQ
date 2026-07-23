import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_strings.dart';
import '../../../app/app_text_styles.dart';
import '../../../app/route_names.dart';
import '../../../core/widgets/quick_action_card.dart';
import '../viewmodel/home_viewmodel.dart';
import 'widgets/ai_insight_card.dart';
import 'widgets/daily_progress_card.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/macros_card.dart';
import 'widgets/meals_section.dart';
import 'widgets/water_card.dart';
import 'widgets/weekly_summary_card.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<HomeViewModel>();

    return Scaffold(
      appBar: const HomeAppBar(),
      body: Obx(() {
        if (vm.isLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: vm.refresh,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.screenPadding,
              vertical: AppDimensions.paddingDefault,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const DailyProgressCard(),
                const SizedBox(height: AppDimensions.spaceXL),
                _SectionLabel(AppStrings.macronutrients),
                const SizedBox(height: AppDimensions.spaceMD),
                const MacrosCard(),
                const SizedBox(height: AppDimensions.spaceXL),
                _SectionLabel(AppStrings.waterIntake),
                const SizedBox(height: AppDimensions.spaceMD),
                const WaterCard(),
                const SizedBox(height: AppDimensions.spaceXL),
                _SectionLabel(AppStrings.quickActions),
                const SizedBox(height: AppDimensions.spaceMD),
                const _QuickActions(),
                const SizedBox(height: AppDimensions.spaceXL),
                const MealsSection(),
                const SizedBox(height: AppDimensions.spaceXL),
                const AiInsightCard(),
                const SizedBox(height: AppDimensions.spaceXL),
                const WeeklySummaryCard(),
                const SizedBox(height: AppDimensions.spaceHuge),
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      text,
      style: AppTextStyles.headlineSmall(
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: QuickActionCard(
            label: AppStrings.scanMeal,
            icon: Icons.document_scanner_outlined,
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.primaryDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            onTap: () => Get.toNamed(Routes.scanner),
          ),
        ),
        const SizedBox(width: AppDimensions.spaceMD),
        Expanded(
          child: QuickActionCard(
            label: AppStrings.mealHistory,
            icon: Icons.history_rounded,
            gradient: const LinearGradient(
              colors: [AppColors.secondary, AppColors.secondaryDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            onTap: () => Get.toNamed(Routes.history),
          ),
        ),
        const SizedBox(width: AppDimensions.spaceMD),
        Expanded(
          child: QuickActionCard(
            label: AppStrings.nutritionAnalytics,
            icon: Icons.bar_chart_rounded,
            gradient: const LinearGradient(
              colors: [AppColors.info, Color(0xFF0D72B8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            onTap: () => Get.toNamed(Routes.analytics),
          ),
        ),
        const SizedBox(width: AppDimensions.spaceMD),
        Expanded(
          child: QuickActionCard(
            label: AppStrings.waterTracker,
            icon: Icons.water_drop_outlined,
            gradient: const LinearGradient(
              colors: [Color(0xFF29B6F6), Color(0xFF0288D1)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            onTap: () => Get.toNamed(Routes.water),
          ),
        ),
      ],
    );
  }
}

class AppBottomNav extends StatefulWidget {
  const AppBottomNav({super.key});

  @override
  State<AppBottomNav> createState() => _AppBottomNavState();
}

class _AppBottomNavState extends State<AppBottomNav> {
  int _selectedIndex = 0;

  static const _items = [
    _NavConfig(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Home',
    ),
    _NavConfig(
      icon: Icons.document_scanner_outlined,
      activeIcon: Icons.document_scanner_rounded,
      label: 'Scan',
    ),
    _NavConfig(
      icon: Icons.history_outlined,
      activeIcon: Icons.history_rounded,
      label: 'History',
    ),
    _NavConfig(
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      label: 'Profile',
    ),
  ];

  void _onTap(int index) {
    if (index == 1) {
      Get.toNamed('/scanner');
      return;
    }
    if (index == 2) {
      Get.toNamed('/history');
      return;
    }
    if (index == 3) {
      Get.toNamed('/profile');
      return;
    }
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

return Container(
      padding: EdgeInsets.only(
        left: AppDimensions.spaceMD,
        right: AppDimensions.spaceMD,
        bottom: MediaQuery.of(context).padding.bottom + AppDimensions.spaceMD,
        top: AppDimensions.spaceSM,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkDivider : AppColors.grey200,
            width: AppDimensions.dividerThickness,
          ),
        ),
      ),
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.white,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? AppColors.black.withValues(alpha: 0.40)
                  : AppColors.primary.withValues(alpha: 0.12),
              blurRadius: 24,
              spreadRadius: 0,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: List.generate(
            _items.length,
            (i) => Expanded(
              child: _NavItem(
                config: _items[i],
                selected: _selectedIndex == i,
                isDark: isDark,
                onTap: () => _onTap(i),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.config,
    required this.selected,
    required this.isDark,
    required this.onTap,
  });

  final _NavConfig config;
  final bool selected;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.spaceMD,
              vertical: AppDimensions.spaceXS,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: Icon(
                selected ? config.activeIcon : config.icon,
                key: ValueKey(selected),
                size: 24,
                color: selected
                    ? AppColors.primary
                    : (isDark ? AppColors.grey500 : AppColors.grey400),
              ),
            ),
          ),

          const SizedBox(height: AppDimensions.spaceXXS),

AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style:
                AppTextStyles.caption(
                  color: selected
                      ? AppColors.primary
                      : (isDark ? AppColors.grey500 : AppColors.grey400),
                ).copyWith(
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
            child: Text(config.label),
          ),

const SizedBox(height: AppDimensions.spaceXXS),
          AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeInOut,
            width: selected ? 16 : 0,
            height: 3,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavConfig {
  const _NavConfig({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}
