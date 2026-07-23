import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../data/models/daily_log_model.dart';
import '../../../data/models/meal_entry_model.dart';
import '../repository/history_repository.dart';

class HistoryViewModel extends GetxController {
  HistoryViewModel({required HistoryRepository repository})
    : _repo = repository;

  final HistoryRepository _repo;

final _selectedDate = Rx<DateTime>(DateTime.now());
  final _meals = RxList<MealEntryModel>([]);
  final _dailyLog = Rxn<DailyLogModel>();
  final _recentLogs = RxList<DailyLogModel>([]);
  final _isLoadingMeals = true.obs;
  final _isLoadingCalendar = true.obs;

DateTime get selectedDate => _selectedDate.value;
  List<MealEntryModel> get meals => _meals;
  DailyLogModel? get dailyLog => _dailyLog.value;
  List<DailyLogModel> get recentLogs => _recentLogs;
  bool get isLoadingMeals => _isLoadingMeals.value;
  bool get isLoadingCalendar => _isLoadingCalendar.value;

  int get totalCalories => _dailyLog.value?.caloriesConsumed ?? 0;
  double get totalProtein => _dailyLog.value?.proteinG ?? 0;
  double get totalCarbs => _dailyLog.value?.carbsG ?? 0;
  double get totalFat => _dailyLog.value?.fatG ?? 0;
  double get totalWater => _dailyLog.value?.waterL ?? 0;

bool get hasData => _meals.isNotEmpty || totalCalories > 0;

bool dateHasData(DateTime date) {
    final id = _dateId(date);
    return _recentLogs.any((l) => l.dateId == id && l.caloriesConsumed > 0);
  }

  StreamSubscription? _mealsSub;
  StreamSubscription? _logSub;

  @override
  void onInit() {
    super.onInit();
    _loadCalendar();
    _subscribeToDate(_selectedDate.value);
  }

void selectDate(DateTime date) {
    if (_dateId(date) == _dateId(_selectedDate.value)) return;
    _selectedDate.value = date;
    _subscribeToDate(date);
  }

void previousDay() =>
      selectDate(_selectedDate.value.subtract(const Duration(days: 1)));

void nextDay() {
    final next = _selectedDate.value.add(const Duration(days: 1));
    if (next.isAfter(DateTime.now())) return;
    selectDate(next);
  }

void goToToday() => selectDate(DateTime.now());

Future<void> _loadCalendar() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    _isLoadingCalendar.value = true;
    final logs = await _repo.recentLogs(uid);
    _recentLogs.assignAll(logs);
    _isLoadingCalendar.value = false;
  }

  void _subscribeToDate(DateTime date) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final dateId = _dateId(date);

    _isLoadingMeals.value = true;
    _meals.clear();
    _dailyLog.value = null;

    _mealsSub?.cancel();
    _logSub?.cancel();

    _mealsSub = _repo.mealsForDate(uid, dateId).listen((list) {
      _meals.assignAll(list);
      _isLoadingMeals.value = false;
    });

    _logSub = _repo.logForDate(uid, dateId).listen((log) {
      _dailyLog.value = log;
    });
  }

  @override
  void onClose() {
    _mealsSub?.cancel();
    _logSub?.cancel();
    super.onClose();
  }

static String _dateId(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}'
      '-${d.day.toString().padLeft(2, '0')}';
}
