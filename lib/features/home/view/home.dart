import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_strings.dart';
import '../../../app/app_text_styles.dart';
import '../viewmodel/home_viewmodel.dart';
import 'widgets/ai_insight_card.dart';
import 'widgets/daily_progress_card.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/macros_card.dart';
import 'widgets/meals_section.dart';
import 'widgets/quick_actions_section.dart';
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
                const MealsSection(),
                const SizedBox(height: AppDimensions.spaceXL),
                const QuickActionsSection(),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(
          Icons.document_scanner_outlined,
          color: AppColors.white,
          size: AppDimensions.iconDefault,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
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
      label: 'Scanner',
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
    if (index == 3) {
      Get.toNamed('/profile');
      return;
    }
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.darkSurface : AppColors.lightSurface;

    return BottomAppBar(
      color: bg,
      elevation: 12,
      notchMargin: 10,
      shape: const CircularNotchedRectangle(),
      child: SizedBox(
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildItem(0),
            _buildItem(1),
            const SizedBox(width: 60),
            _buildItem(2),
            _buildItem(3),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(int index) {
    final cfg = _items[index];
    final selected = _selectedIndex == index;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => _onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMD,
          vertical: AppDimensions.paddingXS,
        ),
        decoration: selected
            ? BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
              )
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selected ? cfg.activeIcon : cfg.icon,
              color: selected
                  ? AppColors.primary
                  : (isDark ? AppColors.grey500 : AppColors.grey400),
              size: 22,
            ),
            if (selected) ...[
              const SizedBox(width: AppDimensions.spaceXS),
              Text(
                cfg.label,
                style: AppTextStyles.labelSmall(color: AppColors.primary),
              ),
            ],
          ],
        ),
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
