import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_text_styles.dart';
import '../../viewmodel/scanner_viewmodel.dart';

class ScannerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ScannerAppBar({super.key, required this.vm, required this.isDark});

  final ScannerViewmodel vm;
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
        'meal_scan'.tr,
        style: AppTextStyles.headlineSmall(color: textColor),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => Get.back(),
      ),
      actions: [
        Obx(
          () => vm.hasResult
              ? TextButton(
                  onPressed: vm.reset,
                  child: Text(
                    'Retake',
                    style: AppTextStyles.labelMedium(color: AppColors.primary),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
