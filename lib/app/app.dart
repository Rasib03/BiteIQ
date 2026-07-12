import 'package:bite_iq/app/app_translations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_binding.dart';
import 'app_strings.dart';
import 'app_theme.dart';
import 'routes.dart';
import 'theme_controller.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key, required initialRoute})
    : _initialRoute = initialRoute;

  final String _initialRoute;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      init: ThemeController(),
      builder: (themeController) {
        return GetMaterialApp(
          title: AppStrings.appName,
          translations: AppTranslations(),
          locale: const Locale('en', 'US'),
          fallbackLocale: Locale('en', 'US'),
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeController.themeMode,
          initialBinding: AppBinding(),
          initialRoute: _initialRoute,
          getPages: AppPages.routes,
        );
      },
    );
  }
}
