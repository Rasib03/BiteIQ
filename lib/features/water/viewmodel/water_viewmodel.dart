import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../data/models/daily_log_model.dart';
import '../../home/repository/home_repository.dart';

class WaterViewModel extends GetxController {
  WaterViewModel({required HomeRepository homeRepository})
    : _repo = homeRepository;

  final HomeRepository _repo;

  final _log = Rxn<DailyLogModel>();
  final _isLoading = true.obs;
  final _waterGoal = 3.0.obs;

  bool get isLoading => _isLoading.value;
  double get consumed => _log.value?.waterL ?? 0;
  double get goal => _waterGoal.value;
  double get progress => goal > 0 ? (consumed / goal).clamp(0.0, 1.0) : 0;
  double get remaining => (goal - consumed).clamp(0, goal);
  int get progressPct => (progress * 100).round();

  StreamSubscription? _sub;

static const quickAmounts = [0.25, 0.33, 0.5, 0.75, 1.0];

  @override
  void onInit() {
    super.onInit();
    _subscribe();
  }

  void _subscribe() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final dateId = _todayId();
    _sub = _repo.dailyLogStream(uid, dateId).listen((log) {
      _log.value = log;
      _isLoading.value = false;
    });
  }

  Future<void> addWater(double litres) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    await _repo.addWater(uid, _todayId(), litres);
  }

  void setGoal(double litres) => _waterGoal.value = litres;

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }

  static String _todayId() {
    final d = DateTime.now();
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }
}
