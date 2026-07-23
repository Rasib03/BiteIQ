import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_colors.dart';
import '../../../app/app_strings.dart';
import '../../../core/exceptions/auth_exception.dart';
import '../../../core/services/notification_service.dart';
import '../repository/auth_repository.dart';

class SignInViewModel extends GetxController {
  SignInViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository;

  final AuthRepository _authRepository;

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  final _isPasswordVisible = false.obs;
  final _isLoading = false.obs;
  final _isGoogleLoading = false.obs;

  bool get isPasswordVisible => _isPasswordVisible.value;
  bool get isLoading => _isLoading.value;
  bool get isGoogleLoading => _isGoogleLoading.value;

  void togglePasswordVisibility() =>
      _isPasswordVisible.value = !_isPasswordVisible.value;

  Future<void> onSignInPressed() async {
    if (!formKey.currentState!.validate()) return;
    FocusManager.instance.primaryFocus?.unfocus();
    _isLoading.value = true;
    try {
      await _authRepository.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      await _scheduleNotifications();
      Get.offAllNamed('/home');
    } on AuthException catch (e) {
      _showErrorSnackbar(e.message);
    } catch (_) {
      _showErrorSnackbar(AppStrings.genericError);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> onGoogleSignInPressed() async {
    FocusManager.instance.primaryFocus?.unfocus();
    _isGoogleLoading.value = true;
    try {
      await _authRepository.signInWithGoogle();
      await _scheduleNotifications();
      Get.offAllNamed('/home');
    } on AuthException catch (e) {
      _showErrorSnackbar(e.message);
    } catch (_) {
      _showErrorSnackbar(AppStrings.genericError);
    } finally {
      _isGoogleLoading.value = false;
    }
  }

Future<void> _scheduleNotifications() async {
    final ns = NotificationService.instance;
    final granted = await ns.requestPermission();
    if (!granted) return;
    await Future.wait([
      ns.scheduleMealReminders(),
      ns.scheduleWaterReminders(),
      ns.scheduleDailySummary(),
    ]);
  }

  void onSignUpPressed() => Get.toNamed('/signUp');

  void onForgotPasswordPressed() => Get.toNamed('/forgotPassword');

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.fieldRequired;
    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(value.trim())) return AppStrings.emailInvalid;
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return AppStrings.fieldRequired;
    if (value.length < 8) return AppStrings.passwordTooShort;
    return null;
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Sign In Failed',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.error,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 4),
      isDismissible: true,
      icon: const Icon(Icons.error_outline_rounded, color: AppColors.white),
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }
}
