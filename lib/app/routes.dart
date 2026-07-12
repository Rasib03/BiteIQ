import 'package:bite_iq/core/middleware/auth_middleware.dart';
import 'package:get/get.dart';
import '../features/about/view/about_screen.dart';
import '../features/authentication/auth_binding.dart';
import '../features/authentication/view/forgot_password.dart';
import '../features/authentication/view/sign_in.dart';
import '../features/authentication/view/sign_up.dart';
import '../features/help_support/view/help_support_screen.dart';
import '../features/home/home_binding.dart';
import '../features/home/view/home.dart';
import '../features/privacy_policy/view/privacy_policy_screen.dart';
import '../features/profile/profile_binding.dart';
import '../features/profile/view/edit_profile.dart';
import '../features/profile/view/profile.dart';
import 'route_names.dart';

class AppPages {
  AppPages._();

  static const String initial = Routes.signIn;

  static final routes = [
    GetPage(
      name: Routes.signIn,
      page: () => const SignIn(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.signUp,
      page: () => const SignUp(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.forgotPassword,
      page: () => const ForgotPassword(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.home,
      page: () => const Home(),
      binding: HomeBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.profile,
      page: () => const Profile(),
      binding: ProfileBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.editProfile,
      page: () => const EditProfile(),
      binding: ProfileBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.about,
      page: () => const AboutScreen(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.helpSupport,
      page: () => const HelpSupportScreen(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.privacyPolicy,
      page: () => const PrivacyPolicyScreen(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
