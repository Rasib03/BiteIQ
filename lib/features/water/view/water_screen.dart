import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_text_styles.dart';
import '../viewmodel/water_viewmodel.dart';

class WaterScreen extends StatelessWidget {
  const WaterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<WaterViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          'Water Tracker',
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
      body: Obx(() {
        if (vm.isLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPadding,
            vertical: AppDimensions.paddingXL,
          ),
          child: Column(
            children: [

              _WaveCard(vm: vm, isDark: isDark),
              const SizedBox(height: AppDimensions.spaceXL),

Text(
                'Quick Add',
                style: AppTextStyles.headlineSmall(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: AppDimensions.spaceMD),
              _QuickAddRow(vm: vm, isDark: isDark),
              const SizedBox(height: AppDimensions.spaceXL),

_CustomAddCard(vm: vm, isDark: isDark),
              const SizedBox(height: AppDimensions.spaceXL),

_StatsRow(vm: vm, isDark: isDark),
              const SizedBox(height: AppDimensions.spaceHuge),
            ],
          ),
        );
      }),
    );
  }
}

class _WaveCard extends StatelessWidget {
  const _WaveCard({required this.vm, required this.isDark});
  final WaterViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.paddingXL),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.info, Color(0xFF0D72B8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
        boxShadow: [
          BoxShadow(
            color: AppColors.info.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Today\'s Water',
            style: AppTextStyles.labelMedium(
              color: AppColors.white.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceMD),

SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: vm.progress,
                  strokeWidth: 12,
                  backgroundColor: AppColors.white.withValues(alpha: 0.20),
                  valueColor: const AlwaysStoppedAnimation(AppColors.white),
                  strokeCap: StrokeCap.round,
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.water_drop_rounded,
                      color: AppColors.white,
                      size: 22,
                    ),
                    const SizedBox(height: AppDimensions.spaceXXS),
                    Text(
                      '${_fmt(vm.consumed)} L',
                      style: AppTextStyles.headlineMedium(
                        color: AppColors.white,
                      ),
                    ),
                    Text(
                      'of ${_fmt(vm.goal)} L',
                      style: AppTextStyles.caption(
                        color: AppColors.white.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.spaceLG),
          Text(
            '${vm.progressPct}% of daily goal',
            style: AppTextStyles.labelMedium(
              color: AppColors.white.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceSM),
          Text(
            '${_fmt(vm.remaining)} L remaining',
            style: AppTextStyles.caption(
              color: AppColors.white.withValues(alpha: 0.65),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAddRow extends StatelessWidget {
  const _QuickAddRow({required this.vm, required this.isDark});
  final WaterViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: WaterViewModel.quickAmounts.map((amount) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.spaceXXS,
            ),
            child: GestureDetector(
              onTap: () => vm.addWater(amount),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: AppDimensions.spaceMD,
                ),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightSurface,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
                  border: Border.all(
                    color: AppColors.info.withValues(alpha: 0.30),
                    width: 1,
                  ),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: AppColors.black.withValues(alpha: 0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.water_drop_outlined,
                      color: AppColors.info,
                      size: 18,
                    ),
                    const SizedBox(height: AppDimensions.spaceXXS),
                    Text(
                      '${_fmt(amount)}L',
                      style: AppTextStyles.labelSmall(color: AppColors.info),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _CustomAddCard extends StatefulWidget {
  const _CustomAddCard({required this.vm, required this.isDark});
  final WaterViewModel vm;
  final bool isDark;

  @override
  State<_CustomAddCard> createState() => _CustomAddCardState();
}

class _CustomAddCardState extends State<_CustomAddCard> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingDefault),
      decoration: BoxDecoration(
        color: widget.isDark ? AppColors.darkCard : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        boxShadow: widget.isDark
            ? null
            : [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _ctrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: AppTextStyles.bodyMedium(
                color: widget.isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
              decoration: InputDecoration(
                hintText: 'Enter amount in litres',
                hintStyle: AppTextStyles.inputHint(),
                suffixText: 'L',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.spaceSM),
          ElevatedButton(
            onPressed: () {
              final val = double.tryParse(_ctrl.text.trim());
              if (val != null && val > 0) {
                widget.vm.addWater(val);
                _ctrl.clear();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.info,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingDefault,
                vertical: AppDimensions.paddingMD,
              ),
            ),
            child: Text(
              'Add',
              style: AppTextStyles.labelMedium(color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.vm, required this.isDark});
  final WaterViewModel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            label: 'Consumed',
            value: '${_fmt(vm.consumed)} L',
            color: AppColors.info,
            isDark: isDark,
          ),
        ),
        const SizedBox(width: AppDimensions.spaceMD),
        Expanded(
          child: _StatCard(
            label: 'Remaining',
            value: '${_fmt(vm.remaining)} L',
            color: AppColors.primary,
            isDark: isDark,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.isDark,
  });
  final String label, value;
  final Color color;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingDefault),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.caption(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXXS),
          Text(value, style: AppTextStyles.headlineSmall(color: color)),
        ],
      ),
    );
  }
}

String _fmt(double v) {
  final r = (v * 100).round() / 100;
  if (r == r.truncateToDouble()) return r.truncate().toString();
  final s = r.toStringAsFixed(2);
  return s.endsWith('0') ? s.substring(0, s.length - 1) : s;
}
