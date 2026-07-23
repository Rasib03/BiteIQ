import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_dimensions.dart';
import '../viewmodel/sign_in_viewmodel.dart';
import 'widgets/sign_in_form.dart';
import 'widgets/sign_in_header.dart';
import 'widgets/sign_in_footer.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<SignInViewModel>();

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
                SignInHeader(),
                SizedBox(height: AppDimensions.spaceXXXL),
                SignInForm(),
                SizedBox(height: AppDimensions.spaceXXL),
                SignInFooter(),
                SizedBox(height: AppDimensions.spaceXXL),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
