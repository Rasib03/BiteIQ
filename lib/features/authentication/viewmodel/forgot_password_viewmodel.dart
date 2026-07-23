import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_colors.dart';
import '../../../app/app_strings.dart';
import '../../../core/exceptions/auth_exception.dart';
import '../repository/auth_repository.dart';

class ForgotPasswordViewModel extends GetxController {
  ForgotPasswordViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository;

  final AuthRepository _authRepository;

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final emailFocusNode = FocusNode();

  final _isLoading = false.obs;
  final _isEmailSent = false.obs;

  bool get isLoading => _isLoading.value;
  bool get isEmailSent => _isEmailSent.value;

  Future<void> onSendResetLinkPressed() async {
    if (!formKey.currentState!.validate()) return;
    FocusManager.instance.primaryFocus?.unfocus();
    _isLoading.value = true;
    try {
      await _authRepository.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );
      _isEmailSent.value = true;
    } on AuthException catch (e) {
      _showErrorSnackbar(e.message);
    } catch (_) {
      _showErrorSnackbar(AppStrings.genericError);
    } finally {
      _isLoading.value = false;
    }
  }

  void onBackToSignInPressed() => Get.back();

  void onTryDifferentEmailPressed() {
    _isEmailSent.value = false;
    emailController.clear();
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.fieldRequired;
    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(value.trim())) return AppStrings.emailInvalid;
    return null;
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Reset Failed',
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
    emailFocusNode.dispose();
    super.onClose();
  }
}
