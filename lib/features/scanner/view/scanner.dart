import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_colors.dart';
import 'widgets/idle/idle_body.dart';
import 'widgets/loading/loading_body.dart';
import 'widgets/result/result_body.dart';
import 'widgets/scanner_app_bar.dart';
import '../viewmodel/scanner_viewmodel.dart';

class Scanner extends StatelessWidget {
  const Scanner({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ScannerViewmodel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: ScannerAppBar(vm: vm, isDark: isDark),
      body: Obx(
        () => AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          child: switch (vm.scanState) {
            ScanState.idle => IdleBody(
              key: const ValueKey('idle'),
              vm: vm,
              isDark: isDark,
            ),
            ScanState.loading => LoadingBody(
              key: const ValueKey('loading'),
              file: vm.pickedFile,
              isDark: isDark,
            ),
            ScanState.result => ResultBody(
              key: const ValueKey('result'),
              vm: vm,
              result: vm.result!,
              isDark: isDark,
            ),
          },
        ),
      ),
    );
  }
}
