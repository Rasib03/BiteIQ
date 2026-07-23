import 'package:get/get.dart';
import 'repository/auth_repository.dart';
import 'repository/firebase_auth_repository.dart';
import 'viewmodel/forgot_password_viewmodel.dart';
import 'viewmodel/sign_in_viewmodel.dart';
import 'viewmodel/sign_up_viewmodel.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => FirebaseAuthRepository());

    Get.lazyPut<SignInViewModel>(
      () => SignInViewModel(authRepository: Get.find<AuthRepository>()),
    );

    Get.lazyPut<SignUpViewModel>(
      () => SignUpViewModel(authRepository: Get.find<AuthRepository>()),
    );

    Get.lazyPut<ForgotPasswordViewModel>(
      () => ForgotPasswordViewModel(authRepository: Get.find<AuthRepository>()),
    );
  }
}
