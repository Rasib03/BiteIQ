import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../app/app_dimensions.dart';
import '../../../viewmodel/scanner_viewmodel.dart';
import '../shared/scanner_error_banner.dart';
import 'pick_button.dart';
import 'scanner_hero.dart';
import 'tip_card.dart';

class IdleBody extends StatelessWidget {
  const IdleBody({super.key, required this.vm, required this.isDark});

  final ScannerViewmodel vm;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenPadding,
        vertical: AppDimensions.paddingXL,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          ScannerHero(isDark: isDark),
          const SizedBox(height: AppDimensions.spaceXXL),

TipCard(isDark: isDark),
          const SizedBox(height: AppDimensions.spaceXXL),

Obx(() {
            final msg = vm.errorMessage;
            if (msg == null) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.spaceLG),
              child: ScannerErrorBanner(message: msg, isDark: isDark),
            );
          }),

PickButton(
            icon: Icons.camera_alt_rounded,
            label: 'Take a Photo',
            subtitle: 'Use your camera for best results',
            gradient: AppColors.primaryGradient,
            onTap: () => vm.captureImageTapped(option: 1),
          ),
          const SizedBox(height: AppDimensions.spaceMD),

PickButton(
            icon: Icons.photo_library_outlined,
            label: 'Choose from Gallery',
            subtitle: 'Pick an existing food photo',
            gradient: const LinearGradient(
              colors: [AppColors.info, Color(0xFF1565C0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            onTap: () => vm.captureImageTapped(option: 2),
          ),
          const SizedBox(height: AppDimensions.spaceHuge),
        ],
      ),
    );
  }
}
