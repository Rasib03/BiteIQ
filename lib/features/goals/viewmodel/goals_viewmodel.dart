import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/user_profile_model.dart';
import '../../profile/repository/profile_repository.dart';

class GoalsViewModel extends GetxController {
  GoalsViewModel({required ProfileRepository profileRepository})
    : _repo = profileRepository;

  final ProfileRepository _repo;

  final _profile = Rxn<UserProfileModel>();
  final _isSaving = false.obs;
  final _isLoading = true.obs;

  bool get isLoading => _isLoading.value;
  bool get isSaving => _isSaving.value;
  UserProfileModel? get profile => _profile.value;

late final calorieGoalCtrl = TextEditingController();
  late final waterGoalCtrl = TextEditingController();
  late final targetWeightCtrl = TextEditingController();
  final _selectedGoal = 'Maintain'.obs;

  String get selectedGoal => _selectedGoal.value;
  static const goals = ['Lose Weight', 'Maintain', 'Gain Weight'];

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final p = await _repo.fetchProfile(uid);
    _profile.value = p;
    if (p != null) {
      calorieGoalCtrl.text = p.dailyCalorieGoal.toString();
      waterGoalCtrl.text = p.dailyWaterGoalL.toStringAsFixed(1);
      targetWeightCtrl.text = p.targetWeightKg > 0
          ? p.targetWeightKg.toInt().toString()
          : '';
      _selectedGoal.value = p.currentGoal;
    }
    _isLoading.value = false;
  }

  void selectGoal(String goal) => _selectedGoal.value = goal;

  Future<void> save() async {
    final p = _profile.value;
    if (FirebaseAuth.instance.currentUser?.uid == null || p == null) return;

    final calories =
        int.tryParse(calorieGoalCtrl.text.trim()) ?? p.dailyCalorieGoal;
    final water =
        double.tryParse(waterGoalCtrl.text.trim()) ?? p.dailyWaterGoalL;
    final targetW =
        double.tryParse(targetWeightCtrl.text.trim()) ?? p.targetWeightKg;

    _isSaving.value = true;
    try {
      final updated = p.copyWith(
        dailyCalorieGoal: calories,
        dailyWaterGoalL: water,
        targetWeightKg: targetW,
        currentGoal: _selectedGoal.value,
      );
      await _repo.updateProfile(updated);
      _profile.value = updated;
      Get.back();
      Get.snackbar(
        'Goals Saved',
        'Your goals have been updated.',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } catch (_) {
      Get.snackbar(
        'Error',
        'Could not save goals. Try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isSaving.value = false;
    }
  }

  @override
  void onClose() {
    calorieGoalCtrl.dispose();
    waterGoalCtrl.dispose();
    targetWeightCtrl.dispose();
    super.onClose();
  }
}
