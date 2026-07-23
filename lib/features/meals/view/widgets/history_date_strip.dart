import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/history_viewmodel.dart';

class HistoryDateStrip extends StatelessWidget {
  const HistoryDateStrip({super.key, required this.vm, required this.isDark});
  final HistoryViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selected = vm.selectedDate;

      final days = List.generate(
        7,
        (i) => selected.subtract(Duration(days: 3 - i)),
      );
      final today = DateTime.now();
      final canGoNext =
          !_isSameDay(selected, today) && selected.isBefore(today);

      return Container(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spaceSM,
          vertical: AppDimensions.spaceMD,
        ),
        child: Row(
          children: [

            _ArrowBtn(
              icon: Icons.chevron_left_rounded,
              onTap: vm.previousDay,
              isDark: isDark,
            ),

Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: days.map((day) {
                  final isSelected = _isSameDay(day, selected);
                  final isToday = _isSameDay(day, today);
                  final isFuture = day.isAfter(today);
                  final hasDot = !isFuture && vm.dateHasData(day);

                  return GestureDetector(
                    onTap: isFuture ? null : () => vm.selectDate(day),
                    child: SizedBox(
                      width: 38,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          Text(
                            _dayLabel(day.weekday),
                            style: AppTextStyles.caption(
                              color: isFuture
                                  ? (isDark
                                        ? AppColors.textDisabledDark
                                        : AppColors.grey300)
                                  : isSelected
                                  ? AppColors.primary
                                  : (isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryLight),
                            ),
                          ),
                          const SizedBox(height: AppDimensions.spaceXXS),

AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.transparent,
                              shape: BoxShape.circle,
                              border: isToday && !isSelected
                                  ? Border.all(
                                      color: AppColors.primary,
                                      width: 1.5,
                                    )
                                  : null,
                            ),
                            child: Center(
                              child: Text(
                                '${day.day}',
                                style: AppTextStyles.labelMedium(
                                  color: isSelected
                                      ? AppColors.white
                                      : isFuture
                                      ? (isDark
                                            ? AppColors.textDisabledDark
                                            : AppColors.grey300)
                                      : (isDark
                                            ? AppColors.textPrimaryDark
                                            : AppColors.textPrimaryLight),
                                ),
                              ),
                            ),
                          ),

const SizedBox(height: AppDimensions.spaceXXS),
                          AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: hasDot ? 1.0 : 0.0,
                            child: Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.white
                                    : AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

_ArrowBtn(
              icon: Icons.chevron_right_rounded,
              onTap: canGoNext ? vm.nextDay : null,
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static String _dayLabel(int weekday) {
    const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return labels[weekday - 1];
  }
}

class _ArrowBtn extends StatelessWidget {
  const _ArrowBtn({required this.icon, required this.isDark, this.onTap});
  final IconData icon;
  final bool isDark;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final active = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceSM),
        child: Icon(
          icon,
          size: AppDimensions.iconLG,
          color: active
              ? (isDark ? AppColors.textPrimaryDark : AppColors.grey700)
              : (isDark ? AppColors.textDisabledDark : AppColors.grey300),
        ),
      ),
    );
  }
}
