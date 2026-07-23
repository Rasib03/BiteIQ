import 'package:get/get.dart';
import '../core/services/notification_service.dart';
import '../features/notifications/viewmodel/notification_settings_viewmodel.dart';
import '../features/notifications/viewmodel/notification_viewmodel.dart';
import 'theme_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ThemeController>(ThemeController(), permanent: true);
    Get.put<NotificationService>(NotificationService.instance, permanent: true);
    Get.put<NotificationViewModel>(NotificationViewModel(), permanent: true);
    Get.put<NotificationSettingsViewModel>(
      NotificationSettingsViewModel(),
      permanent: true,
    );
  }
}
