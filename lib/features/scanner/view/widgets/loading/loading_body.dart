import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../app/app_dimensions.dart';
import '../../../../../app/app_text_styles.dart';
import 'loading_steps.dart';

class LoadingBody extends StatefulWidget {
  const LoadingBody({super.key, required this.file, required this.isDark});

  final File? file;
  final bool isDark;

  @override
  State<LoadingBody> createState() => _LoadingBodyState();
}

class _LoadingBodyState extends State<LoadingBody>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.screenPadding),
      child: Column(
        children: [
          const SizedBox(height: AppDimensions.spaceLG),

if (widget.file != null)
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
                  child: Image.file(
                    widget.file!,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusXXL,
                    ),
                  ),
                ),

                _PulsingIcon(pulse: _pulse, size: 80),
              ],
            ),

if (widget.file == null) _PulsingIcon(pulse: _pulse, size: 100),

          const SizedBox(height: AppDimensions.spaceXXL),

          Text(
            'Analysing your meal…',
            style: AppTextStyles.headlineSmall(
              color: widget.isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: AppDimensions.spaceSM),
          Text(
            'Gemini AI is identifying nutrients',
            style: AppTextStyles.bodySmall(
              color: widget.isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXXL),

const LinearProgressIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.primaryLight,
            borderRadius: BorderRadius.all(
              Radius.circular(AppDimensions.radiusFull),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceLG),

LoadingStep(
            icon: Icons.image_search_rounded,
            label: 'Processing image',
            isDark: widget.isDark,
          ),
          LoadingStep(
            icon: Icons.biotech_outlined,
            label: 'Identifying ingredients',
            isDark: widget.isDark,
          ),
          LoadingStep(
            icon: Icons.calculate_outlined,
            label: 'Calculating macros',
            isDark: widget.isDark,
          ),
        ],
      ),
    );
  }
}

class _PulsingIcon extends StatelessWidget {
  const _PulsingIcon({required this.pulse, required this.size});
  final AnimationController pulse;
  final double size;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulse,
      builder: (_, __) => Transform.scale(
        scale: 0.9 + 0.1 * pulse.value,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(
              alpha: 0.15 + 0.1 * pulse.value,
            ),
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary, width: 2),
          ),
          child: Icon(
            Icons.auto_awesome_rounded,
            size: size * 0.44,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
