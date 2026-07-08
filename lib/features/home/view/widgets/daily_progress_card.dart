import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/home_viewmodel.dart';

class DailyProgressCard extends StatelessWidget {
  const DailyProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<HomeViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final percent = (vm.calorieProgress * 100).toInt();
      return Container(
        padding: const EdgeInsets.all(AppDimensions.paddingXL),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.35),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.todayProgress,
                    style: AppTextStyles.labelMedium(
                      color: AppColors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spaceSM),
                  Text(
                    '${vm.caloriesConsumed}',
                    style: AppTextStyles.displayMedium(color: AppColors.white),
                  ),
                  Text(
                    AppStrings.kcal,
                    style: AppTextStyles.bodySmall(
                      color: AppColors.white.withValues(alpha: 0.75),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spaceXL),
                  _CalorieStat(
                    label: AppStrings.calorieGoal,
                    value: '${vm.calorieGoal} kcal',
                  ),
                  const SizedBox(height: AppDimensions.spaceSM),
                  _CalorieStat(
                    label: AppStrings.caloriesRemaining,
                    value: '${vm.caloriesRemaining} kcal',
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 110,
              height: 110,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: const Size(110, 110),
                    painter: _RadialProgressPainter(
                      progress: vm.calorieProgress,
                      isDark: isDark,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$percent%',
                        style: AppTextStyles.headlineMedium(
                          color: AppColors.white,
                        ),
                      ),
                      Text(
                        'done',
                        style: AppTextStyles.caption(
                          color: AppColors.white.withValues(alpha: 0.75),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _CalorieStat extends StatelessWidget {
  const _CalorieStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$label: ',
          style: AppTextStyles.caption(
            color: AppColors.white.withValues(alpha: 0.75),
          ),
        ),
        Text(value, style: AppTextStyles.labelSmall(color: AppColors.white)),
      ],
    );
  }
}

class _RadialProgressPainter extends CustomPainter {
  _RadialProgressPainter({required this.progress, required this.isDark});

  final double progress;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 8;
    const strokeWidth = 10.0;

    final bgPaint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    final fgPaint = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress.clamp(0.0, 1.0),
      false,
      fgPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RadialProgressPainter old) =>
      old.progress != progress;
}
