import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

abstract class _Ch {
  static const String mealId = 'bite_iq_meal_reminders';
  static const String mealName = 'Meal Reminders';
  static const String mealDesc =
      'Reminders to log your breakfast, lunch, snack and dinner.';

  static const String waterId = 'bite_iq_water_reminders';
  static const String waterName = 'Water Reminders';
  static const String waterDesc =
      'Periodic nudges to stay hydrated throughout the day.';

  static const String goalId = 'bite_iq_goal_alerts';
  static const String goalName = 'Goal Alerts';
  static const String goalDesc =
      'Alerts when you reach or exceed your daily nutrition goals.';
}

abstract class NotificationId {
  static const int breakfast = 100;
  static const int lunch = 101;
  static const int snack = 102;
  static const int dinner = 103;

static const int waterBase = 200;

  static const int goalReached = 300;
  static const int dailySummary = 400;
}

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

Future<void> init() async {
    if (_ready) return;

tz.initializeTimeZones();

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwin = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      settings: const InitializationSettings(android: android, iOS: darwin),
      onDidReceiveNotificationResponse: _onTapped,
    );

    await _createChannel(
      id: _Ch.mealId,
      name: _Ch.mealName,
      description: _Ch.mealDesc,
      importance: Importance.high,
    );
    await _createChannel(
      id: _Ch.waterId,
      name: _Ch.waterName,
      description: _Ch.waterDesc,
      importance: Importance.defaultImportance,
    );
    await _createChannel(
      id: _Ch.goalId,
      name: _Ch.goalName,
      description: _Ch.goalDesc,
      importance: Importance.high,
    );

    _ready = true;
    debugPrint('[NotificationService] Initialised ✓');
  }

Future<bool> requestPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      return await android.requestNotificationsPermission() ?? false;
    }
    return true;
  }

Future<void> scheduleMealReminders() async {
    await Future.wait([
      _dailyAt(
        id: NotificationId.breakfast,
        channelId: _Ch.mealId,
        title: '🍳 Time for Breakfast!',
        body: 'Start your day right — log your breakfast in BiteIQ.',
        hour: 8,
        minute: 0,
      ),
      _dailyAt(
        id: NotificationId.lunch,
        channelId: _Ch.mealId,
        title: "🥗 Lunch O'Clock",
        body: "Don't forget to log your lunch and keep your macros on track.",
        hour: 13,
        minute: 0,
      ),
      _dailyAt(
        id: NotificationId.snack,
        channelId: _Ch.mealId,
        title: '🍎 Snack Time',
        body: 'Had a snack? Log it quickly before you forget.',
        hour: 16,
        minute: 0,
      ),
      _dailyAt(
        id: NotificationId.dinner,
        channelId: _Ch.mealId,
        title: '🍽️ Dinner Check-in',
        body: "Evening! Log your dinner to complete today's nutrition log.",
        hour: 19,
        minute: 30,
      ),
    ]);
    debugPrint('[NotificationService] Meal reminders scheduled ✓');
  }

  Future<void> cancelMealReminders() => Future.wait([
    _plugin.cancel(id: NotificationId.breakfast),
    _plugin.cancel(id: NotificationId.lunch),
    _plugin.cancel(id: NotificationId.snack),
    _plugin.cancel(id: NotificationId.dinner),
  ]);

Future<void> scheduleWaterReminders({
    int intervalHours = 2,
    int startHour = 8,
    int endHour = 20,
  }) async {
    await cancelWaterReminders();
    int slot = 0;
    final futures = <Future<void>>[];
    for (int h = startHour; h <= endHour; h += intervalHours) {
      futures.add(
        _dailyAt(
          id: NotificationId.waterBase + slot,
          channelId: _Ch.waterId,
          title: '💧 Hydration Check',
          body: 'Have you had enough water today? Tap to log your intake.',
          hour: h,
          minute: 0,
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      );
      slot++;
    }
    await Future.wait(futures);
    debugPrint('[NotificationService] Water reminders scheduled ✓');
  }

  Future<void> cancelWaterReminders() => Future.wait(
    List.generate(10, (i) => _plugin.cancel(id: NotificationId.waterBase + i)),
  );

Future<void> showGoalReachedAlert({required String goalName}) async {
    await _plugin.show(
      id: NotificationId.goalReached,
      title: '🎯 $goalName Goal Reached!',
      body: "Great work — you've hit your $goalName goal for today.",
      notificationDetails: _details(
        channelId: _Ch.goalId,
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
  }

Future<void> scheduleDailySummary() => _dailyAt(
    id: NotificationId.dailySummary,
    channelId: _Ch.goalId,
    title: "📊 Today's Nutrition Summary",
    body: 'Check how you did today — open BiteIQ for your daily report.',
    hour: 21,
    minute: 0,
  );

  Future<void> cancelDailySummary() =>
      _plugin.cancel(id: NotificationId.dailySummary);

Future<void> cancelAll() async {
    await _plugin.cancelAll();
    debugPrint('[NotificationService] All notifications cancelled ✓');
  }

Future<void> _dailyAt({
    required int id,
    required String channelId,
    required String title,
    required String body,
    required int hour,
    required int minute,
    Importance importance = Importance.high,
    Priority priority = Priority.high,
  }) async {
    final scheduledDate = _nextInstanceOf(hour, minute);
    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      notificationDetails: _details(
        channelId: channelId,
        importance: importance,
        priority: priority,
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

tz.TZDateTime _nextInstanceOf(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  NotificationDetails _details({
    required String channelId,
    required Importance importance,
    required Priority priority,
  }) {
    final android = AndroidNotificationDetails(
      channelId,
      channelId,
      importance: importance,
      priority: priority,
      icon: '@mipmap/ic_launcher',
      color: const Color(0xFF4CAF7D),
    );
    const darwin = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    return NotificationDetails(android: android, iOS: darwin);
  }

  Future<void> _createChannel({
    required String id,
    required String name,
    required String description,
    required Importance importance,
  }) async {
    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidPlugin?.createNotificationChannel(
      AndroidNotificationChannel(
        id,
        name,
        description: description,
        importance: importance,
      ),
    );
  }

  static void _onTapped(NotificationResponse response) {
    debugPrint(
      '[NotificationService] Tapped id=${response.id} payload=${response.payload}',
    );
    Get.toNamed('/notifications');
  }
}
