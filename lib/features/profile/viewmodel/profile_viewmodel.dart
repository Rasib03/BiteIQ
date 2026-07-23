import 'dart:async';
import 'package:bite_iq/app/app_dimensions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_colors.dart';
import '../../../app/route_names.dart';
import '../../../core/services/notification_service.dart';
import '../../../data/models/user_profile_model.dart';
import '../../authentication/repository/auth_repository.dart';
import '../repository/profile_repository.dart';

class ProfileViewModel extends GetxController {
  ProfileViewModel({
    required ProfileRepository profileRepository,
    required AuthRepository authRepository,
  }) : _profileRepo = profileRepository,
       _authRepo = authRepository;

  final ProfileRepository _profileRepo;
  final AuthRepository _authRepo;

  final _profile = Rxn<UserProfileModel>();
  final _isLoading = true.obs;

  UserProfileModel? get profile => _profile.value;
  bool get isLoading => _isLoading.value;

  String get userName => _profile.value?.displayName ?? '';
  String get userEmail => _profile.value?.email ?? '';
  String get avatarInitials => _profile.value?.avatarInitials ?? '?';

  String get height =>
      _profile.value?.heightCm != null && _profile.value!.heightCm > 0
      ? '${_profile.value!.heightCm.toInt()}'
      : '--';
  String get weight =>
      _profile.value?.weightKg != null && _profile.value!.weightKg > 0
      ? '${_profile.value!.weightKg.toInt()}'
      : '--';
  String get bmi => _profile.value != null && _profile.value!.bmi > 0
      ? _profile.value!.bmi.toStringAsFixed(1)
      : '--';
  String get bmiLabel => _profile.value?.bmiLabel ?? '--';
  int get dailyCalorieGoal => _profile.value?.dailyCalorieGoal ?? 2000;
  String get currentGoal => _profile.value?.currentGoal ?? '--';
  String get targetWeight =>
      _profile.value?.targetWeightKg != null &&
          _profile.value!.targetWeightKg > 0
      ? '${_profile.value!.targetWeightKg.toInt()} kg'
      : '--';
  int get dailyCalories => _profile.value?.dailyCalorieGoal ?? 2000;
  String get dailyWaterGoal =>
      '${_profile.value?.dailyWaterGoalL.toStringAsFixed(1) ?? '3.0'} L';

  int get currentStreak => _profile.value?.streakDays ?? 0;
  int get mealsLogged => _profile.value?.mealsLogged ?? 0;
  int get waterGoalsDone => _profile.value?.waterGoalsDone ?? 0;
  int get totalCaloriesTracked => _profile.value?.totalCaloriesTracked ?? 0;

  StreamSubscription? _profileSub;

  @override
  void onInit() {
    super.onInit();
    _loadProfile();
  }

  void _loadProfile() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    _profileSub = _profileRepo.profileStream(uid).listen((p) {
      _profile.value = p;
      _isLoading.value = false;
    });
  }

  void onEditProfileTapped() => Get.toNamed('/editProfile');

  void onNotificationsTapped() => Get.toNamed(Routes.notificationSettings);

  void onLanguageTapped() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(
          vertical: AppDimensions.spaceLG,
          horizontal: AppDimensions.space,
        ),
        decoration: BoxDecoration(
          color: Get.isDarkMode ? AppColors.grey400 : AppColors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppDimensions.spaceLG),
            topRight: Radius.circular(AppDimensions.spaceLG),
          ),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.language, color: Colors.blue),
              title: const Text('English'),
              trailing: Get.locale?.languageCode == 'en'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                Get.updateLocale(const Locale('en', 'US'));
                Get.back();
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.language, color: Colors.green),
              title: const Text('اردو'),
              trailing: Get.locale?.languageCode == 'ur'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                Get.updateLocale(const Locale('ur', 'PK'));
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  void onPrivacyPolicyTapped() => Get.toNamed(Routes.privacyPolicy);

  void onHelpSupportTapped() => Get.toNamed(Routes.helpSupport);

  void onAboutTapped() => Get.toNamed(Routes.about);

  Future<void> onLogoutTapped() async {
    NotificationService.instance.cancelAll();
    await _authRepo.signOut();
    Get.offAllNamed(Routes.signIn);
  }

  void onDeleteAccountTapped() {
    Get.defaultDialog(
      title: 'Delete Account',
      middleText:
          'This will permanently delete your account and all data. This cannot be undone.',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: AppColors.white,
      buttonColor: AppColors.error,
      onConfirm: () async {
        Get.back();
        try {
          await FirebaseAuth.instance.currentUser?.delete();
          Get.offAllNamed(Routes.signIn);
        } catch (_) {}
      },
    );
  }

  @override
  void onClose() {
    _profileSub?.cancel();
    super.onClose();
  }
}
