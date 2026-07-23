import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_text_styles.dart';
import '../viewmodel/history_viewmodel.dart';
import 'widgets/history_date_strip.dart';
import 'widgets/history_empty.dart';
import 'widgets/history_meal_list.dart';
import 'widgets/history_summary_bar.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<HistoryViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: _HistoryAppBar(vm: vm, isDark: isDark),
      body: Column(
        children: [

          HistoryDateStrip(vm: vm, isDark: isDark),

Expanded(
            child: Obx(() {
              if (vm.isLoadingMeals) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              }
              if (!vm.hasData) {
                return HistoryEmpty(
                  isDark: isDark,
                  selectedDate: vm.selectedDate,
                );
              }
              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () async {
                  vm.selectDate(vm.selectedDate);
                },
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.screenPadding,
                    vertical: AppDimensions.paddingXL,
                  ),
                  children: [
                    HistorySummaryBar(vm: vm, isDark: isDark),
                    const SizedBox(height: AppDimensions.spaceXL),
                    HistoryMealList(vm: vm, isDark: isDark),
                    const SizedBox(height: AppDimensions.spaceHuge),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _HistoryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _HistoryAppBar({required this.vm, required this.isDark});
  final HistoryViewModel vm;
  final bool isDark;

  @override
  Size get preferredSize => const Size.fromHeight(AppDimensions.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final textColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return AppBar(
      title: Text(
        'meal_history'.tr,
        style: AppTextStyles.headlineSmall(color: textColor),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => Get.back(),
      ),
      actions: [

        Obx(() {
          final isToday = _isSameDay(vm.selectedDate, DateTime.now());
          if (isToday) return const SizedBox.shrink();
          return TextButton(
            onPressed: vm.goToToday,
            child: Text(
              'Today',
              style: AppTextStyles.labelMedium(color: AppColors.primary),
            ),
          );
        }),
      ],
    );
  }

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
