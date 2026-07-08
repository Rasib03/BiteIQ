import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_dimensions.dart';
import '../viewmodel/sign_up_viewmodel.dart';
import 'widgets/sign_up_footer.dart';
import 'widgets/sign_up_form.dart';
import 'widgets/sign_up_header.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<SignUpViewModel>();

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: vm.formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.screenPadding,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: AppDimensions.spaceGiant),
                SignUpHeader(),
                SizedBox(height: AppDimensions.spaceXXXL),
                SignUpForm(),
                SizedBox(height: AppDimensions.spaceXXL),
                SignUpFooter(),
                SizedBox(height: AppDimensions.spaceXXL),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
