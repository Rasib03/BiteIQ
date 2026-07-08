import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_dimensions.dart';
import '../viewmodel/forgot_password_viewmodel.dart';
import 'widgets/forgot_password_input_view.dart';
import 'widgets/forgot_password_success_view.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ForgotPasswordViewModel>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPadding,
          ),
          child: Obx(
            () => vm.isEmailSent
                ? const ForgotPasswordSuccessView()
                : const ForgotPasswordInputView(),
          ),
        ),
      ),
    );
  }
}
