import 'package:get/get.dart';
import '../../../core/services/notification_service.dart';

class NotificationSettingsViewModel extends GetxController {
  final mealsEnabled = true.obs;
  final waterEnabled = true.obs;
  final summaryEnabled = true.obs;
  final goalsEnabled = true.obs;

  final _ns = NotificationService.instance;

  void toggleMeals(bool v) {
    mealsEnabled.value = v;
    if (v) {
      _ns.scheduleMealReminders();
    } else {
      _ns.cancelMealReminders();
    }
  }

  void toggleWater(bool v) {
    waterEnabled.value = v;
    if (v) {
      _ns.scheduleWaterReminders();
    } else {
      _ns.cancelWaterReminders();
    }
  }

  void toggleSummary(bool v) {
    summaryEnabled.value = v;
    if (v) {
      _ns.scheduleDailySummary();
    } else {
      _ns.cancelDailySummary();
    }
  }

  void toggleGoals(bool v) => goalsEnabled.value = v;

  void disableAll() {
    toggleMeals(false);
    toggleWater(false);
    toggleSummary(false);
    toggleGoals(false);
  }
}
