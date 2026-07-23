import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../home/repository/home_repository.dart';

class AnalyticsDay {
  const AnalyticsDay({
    required this.label,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.water,
    required this.isToday,
  });
  final String label;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final double water;
  final bool isToday;
}

class AnalyticsViewModel extends GetxController {
  AnalyticsViewModel({required HomeRepository homeRepository})
    : _repo = homeRepository;

  final HomeRepository _repo;

  final _weekDays = RxList<AnalyticsDay>([]);
  final _isLoading = true.obs;
  final _calorieGoal = 2000.obs;

  List<AnalyticsDay> get weekDays => _weekDays;
  bool get isLoading => _isLoading.value;
  int get calorieGoal => _calorieGoal.value;

  int get avgCalories {
    final filled = _weekDays.where((d) => d.calories > 0).toList();
    if (filled.isEmpty) return 0;
    return (filled.map((d) => d.calories).reduce((a, b) => a + b) /
            filled.length)
        .round();
  }

  double get avgProtein {
    final filled = _weekDays.where((d) => d.protein > 0).toList();
    if (filled.isEmpty) return 0;
    return filled.map((d) => d.protein).reduce((a, b) => a + b) / filled.length;
  }

  double get avgCarbs {
    final filled = _weekDays.where((d) => d.carbs > 0).toList();
    if (filled.isEmpty) return 0;
    return filled.map((d) => d.carbs).reduce((a, b) => a + b) / filled.length;
  }

  double get avgFat {
    final filled = _weekDays.where((d) => d.fat > 0).toList();
    if (filled.isEmpty) return 0;
    return filled.map((d) => d.fat).reduce((a, b) => a + b) / filled.length;
  }

  double get weeklyGoalHitRate {
    if (_weekDays.isEmpty) return 0;
    final hit = _weekDays
        .where((d) => d.calories > 0 && d.calories >= _calorieGoal.value * 0.8)
        .length;
    return hit / _weekDays.length;
  }

  StreamSubscription? _sub;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  @override
  Future<void> refresh() async {
    await _sub?.cancel();
    _load();
  }

  void _load() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final today = DateTime.now();

    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final dateIds = List.generate(7, (i) {
      final d = weekStart.add(Duration(days: i));
      return _dateId(d);
    });

    _sub = _repo.weeklyLogsStream(uid, dateIds).listen((logs) {
      final logMap = {for (final l in logs) l.dateId: l};
      _weekDays.value = List.generate(7, (i) {
        final day = weekStart.add(Duration(days: i));
        final id = _dateId(day);
        final log = logMap[id];
        return AnalyticsDay(
          label: _dayLabel(day.weekday),
          calories: log?.caloriesConsumed ?? 0,
          protein: log?.proteinG ?? 0,
          carbs: log?.carbsG ?? 0,
          fat: log?.fatG ?? 0,
          water: log?.waterL ?? 0,
          isToday: id == _dateId(today),
        );
      });
      _isLoading.value = false;
    });
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }

  static String _dateId(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static String _dayLabel(int weekday) {
    const l = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return l[weekday - 1];
  }
}
