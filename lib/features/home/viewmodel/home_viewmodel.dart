import 'dart:async';
import 'package:bite_iq/data/models/notification_item.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../core/services/notification_service.dart';
import '../../../data/models/daily_log_model.dart';
import '../../../data/models/meal_entry_model.dart';
import '../../../data/models/user_profile_model.dart';
import '../../notifications/viewmodel/notification_viewmodel.dart';
import '../../profile/repository/profile_repository.dart';
import '../repository/home_repository.dart';

class HomeViewModel extends GetxController {
  HomeViewModel({
    required HomeRepository homeRepository,
    required ProfileRepository profileRepository,
  }) : _homeRepo = homeRepository,
       _profileRepo = profileRepository;

  final HomeRepository _homeRepo;
  final ProfileRepository _profileRepo;

  final _profile = Rxn<UserProfileModel>();
  final _dailyLog = Rx<DailyLogModel>(DailyLogModel(dateId: _todayId()));
  final _meals = RxList<MealEntryModel>([]);
  final _weeklyLogs = RxList<DailyLogModel>([]);
  final _isLoading = true.obs;

  bool _calorieGoalNotified = false;

  UserProfileModel? get profile => _profile.value;
  DailyLogModel get dailyLog => _dailyLog.value;
  List<MealEntryModel> get meals => _meals;
  List<DailyLogModel> get weeklyLogs => _weeklyLogs;
  bool get isLoading => _isLoading.value;

  String get userName =>
      _profile.value?.displayName.split(' ').first ?? 'there';
  String get avatarInitials => _profile.value?.avatarInitials ?? '?';

  int get calorieGoal => _profile.value?.dailyCalorieGoal ?? 2000;
  int get caloriesConsumed => _dailyLog.value.caloriesConsumed;
  int get caloriesRemaining =>
      (calorieGoal - caloriesConsumed).clamp(0, calorieGoal);
  double get calorieProgress =>
      calorieGoal > 0 ? (caloriesConsumed / calorieGoal).clamp(0.0, 1.0) : 0;

  double get proteinCurrent => _dailyLog.value.proteinG;
  double get proteinTarget => (calorieGoal * 0.30 / 4).ceilToDouble();
  double get carbsCurrent => _dailyLog.value.carbsG;
  double get carbsTarget => (calorieGoal * 0.45 / 4).ceilToDouble();
  double get fatCurrent => _dailyLog.value.fatG;
  double get fatTarget => (calorieGoal * 0.25 / 9).ceilToDouble();

  double get waterConsumed => _dailyLog.value.waterL;
  double get waterGoal => _profile.value?.dailyWaterGoalL ?? 3.0;
  double get waterProgress =>
      waterGoal > 0 ? (waterConsumed / waterGoal).clamp(0.0, 1.0) : 0;

  String get aiInsightMessage {
    final pct = (calorieProgress * 100).toInt();
    if (pct < 30) {
      return "Great start! You've consumed $pct% of your calorie goal today.";
    }

    if (pct < 70) return "You're $pct% toward your calorie goal. Keep it up!";
    if (pct < 90) {
      return "Almost there — $pct% of your goal reached. Consider a light snack.";
    }

    return "You've hit $pct% of your calorie goal. Great work today!";
  }

  String get greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'home_good_morning'.tr;
    if (h < 17) return 'home_good_afternoon'.tr;
    return 'home_good_evening'.tr;
  }

  List<WeekDayData> get weekDays {
    final today = DateTime.now();
    return List.generate(7, (i) {
      final day = today.subtract(Duration(days: today.weekday - 1 - i));
      final dateId = _dateId(day);
      final log = _weeklyLogs.firstWhereOrNull((l) => l.dateId == dateId);
      final pct = calorieGoal > 0
          ? ((log?.caloriesConsumed ?? 0) / calorieGoal).clamp(0.0, 1.0)
          : 0.0;
      return WeekDayData(
        label: _dayLabel(day.weekday),
        percentage: pct,
        isToday: dateId == _todayId(),
      );
    });
  }

  StreamSubscription? _logSub;
  StreamSubscription? _mealsSub;
  StreamSubscription? _weeklySub;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  void scannerTapped() {
    Get.toNamed('/scanner');
  }

  void historyTapped() {
    Get.toNamed('/history');
  }

  Future<void> _load() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final today = _todayId();

    _profile.value = await _profileRepo.fetchProfile(uid);
    _isLoading.value = false;

    _logSub = _homeRepo.dailyLogStream(uid, today).listen((log) {
      _dailyLog.value = log;
      _checkGoals();
    });

    _mealsSub = _homeRepo.todaysMealsStream(uid, today).listen((list) {
      _meals.assignAll(list);
    });
    final weekIds = List.generate(7, (i) {
      final d = DateTime.now().subtract(
        Duration(days: DateTime.now().weekday - 1 - i),
      );
      return _dateId(d);
    });
    _weeklySub = _homeRepo.weeklyLogsStream(uid, weekIds).listen((list) {
      _weeklyLogs.assignAll(list);
    });
  }

  Future<void> addWater(double amountL) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    await _homeRepo.addWater(uid, _todayId(), amountL);
  }

  @override
  Future<void> refresh() async {
    _isLoading.value = true;
    _calorieGoalNotified = false;
    await _logSub?.cancel();
    await _mealsSub?.cancel();
    await _weeklySub?.cancel();
    await _load();
  }

  void _checkGoals() {
    if (!_calorieGoalNotified &&
        caloriesConsumed >= calorieGoal &&
        calorieGoal > 0) {
      _calorieGoalNotified = true;
      NotificationService.instance.showGoalReachedAlert(goalName: 'Calorie');
      Get.find<NotificationViewModel>().add(
        title: '🎯 Calorie Goal Reached!',
        body: "Great work — you've hit your calorie goal for today.",
        type: NotificationType.goal,
      );
    }
  }

  @override
  void onClose() {
    _logSub?.cancel();
    _mealsSub?.cancel();
    _weeklySub?.cancel();
    super.onClose();
  }

  static String _todayId() => _dateId(DateTime.now());

  static String _dateId(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static String _dayLabel(int weekday) {
    const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return labels[weekday - 1];
  }
}

class WeekDayData {
  const WeekDayData({
    required this.label,
    required this.percentage,
    required this.isToday,
  });

  final String label;
  final double percentage;
  final bool isToday;
}
