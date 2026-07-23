import 'package:bite_iq/features/profile/viewmodel/profile_viewmodel.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_colors.dart';
import '../../../data/models/user_profile_model.dart';
import '../repository/profile_repository.dart';

class EditProfileViewModel extends GetxController {
  EditProfileViewModel({required ProfileRepository profileRepository})
    : _profileRepo = profileRepository;

  final ProfileRepository _profileRepo;

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  final targetWeightController = TextEditingController();
  final calorieGoalController = TextEditingController();
  final waterGoalController = TextEditingController();

  final _selectedGoal = 'Maintain'.obs;
  final _selectedGender = 'Male'.obs;
  final _isLoading = false.obs;
  final _isSaved = false.obs;

  bool get isLoading => _isLoading.value;
  bool get isSaved => _isSaved.value;
  String get selectedGoal => _selectedGoal.value;
  String get selectedGender => _selectedGender.value;

  static const List<String> goalOptions = [
    'Lose Weight',
    'Maintain',
    'Gain Weight',
  ];

  static const List<String> genderOptions = ['Male', 'Female'];

  @override
  void onInit() {
    super.onInit();
    try {
      final profileVm = Get.find<ProfileViewModel>();
      prefillFrom(profileVm.profile);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void setGoal(String? value) {
    if (value != null) _selectedGoal.value = value;
  }

  void setGender(String? value) {
    if (value != null) _selectedGender.value = value;
  }

  void prefillFrom(UserProfileModel? profile) {
    if (profile == null) return;
    nameController.text = profile.displayName;
    heightController.text = profile.heightCm > 0
        ? profile.heightCm.toInt().toString()
        : '';
    weightController.text = profile.weightKg > 0
        ? profile.weightKg.toInt().toString()
        : '';
    targetWeightController.text = profile.targetWeightKg > 0
        ? profile.targetWeightKg.toInt().toString()
        : '';
    calorieGoalController.text = profile.dailyCalorieGoal.toString();
    waterGoalController.text = profile.dailyWaterGoalL.toStringAsFixed(1);
    _selectedGoal.value = profile.currentGoal;
    _selectedGender.value = profile.currentGender;
  }

  Future<void> onSavePressed() async {
    if (!formKey.currentState!.validate()) return;
    FocusManager.instance.primaryFocus?.unfocus();

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    _isLoading.value = true;
    try {
      final current = await _profileRepo.fetchProfile(uid);
      final updated =
          (current ?? UserProfileModel(uid: uid, displayName: '', email: ''))
              .copyWith(
                displayName: nameController.text.trim(),
                heightCm: double.tryParse(heightController.text) ?? 0,
                weightKg: double.tryParse(weightController.text) ?? 0,
                targetWeightKg:
                    double.tryParse(targetWeightController.text) ?? 0,
                dailyCalorieGoal:
                    int.tryParse(calorieGoalController.text) ?? 2000,
                dailyWaterGoalL:
                    double.tryParse(waterGoalController.text) ?? 3.0,
                currentGoal: _selectedGoal.value,
                currentGender: _selectedGender.value,
              );
      await _profileRepo.updateProfile(updated);
      _isSaved.value = true;
      Get.back();
      Get.snackbar(
        'Profile Updated',
        'Your changes have been saved.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        duration: const Duration(seconds: 3),
        icon: const Icon(
          Icons.check_circle_outline_rounded,
          color: AppColors.white,
        ),
      );
    } catch (_) {
      Get.snackbar(
        'Save Failed',
        'Could not save your changes. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        duration: const Duration(seconds: 4),
        icon: const Icon(Icons.error_outline_rounded, color: AppColors.white),
      );
    } finally {
      _isLoading.value = false;
    }
  }

  String? validateName(String? v) {
    if (v == null || v.trim().isEmpty) return 'Name is required.';
    if (v.trim().length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  String? validatePositiveNumber(String? v, String fieldName) {
    if (v == null || v.isEmpty) return null;
    final n = double.tryParse(v);
    if (n == null || n <= 0) return 'Enter a valid $fieldName.';
    return null;
  }

  String? validateCalorieGoal(String? v) {
    if (v == null || v.isEmpty) return 'Calorie goal is required.';
    final n = int.tryParse(v);
    if (n == null || n < 500 || n > 10000) {
      return 'Enter a value between 500–10000.';
    }
    return null;
  }

  String? validateWaterGoal(String? v) {
    if (v == null || v.isEmpty) return 'Water goal is required.';
    final n = double.tryParse(v);
    if (n == null || n < 0.5 || n > 10) {
      return 'Enter a value between 0.5–10 L.';
    }

    return null;
  }

  @override
  void onClose() {
    nameController.dispose();
    heightController.dispose();
    weightController.dispose();
    targetWeightController.dispose();
    calorieGoalController.dispose();
    waterGoalController.dispose();
    super.onClose();
  }
}
