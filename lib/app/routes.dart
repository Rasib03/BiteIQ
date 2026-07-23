import 'package:bite_iq/core/middleware/auth_middleware.dart';
import 'package:bite_iq/features/analytics/analytics_binding.dart';
import 'package:bite_iq/features/analytics/view/analytics_screen.dart';
import 'package:bite_iq/features/goals/goals_binding.dart';
import 'package:bite_iq/features/goals/view/goals_screen.dart';
import 'package:bite_iq/features/meals/history_binding.dart';
import 'package:bite_iq/features/meals/view/history_screen.dart';
import 'package:bite_iq/features/notifications/view/notification_screen.dart';
import 'package:bite_iq/features/notifications/view/notification_settings_screen.dart';
import 'package:bite_iq/features/scanner/scanner_binding.dart';
import 'package:bite_iq/features/scanner/view/scanner.dart';
import 'package:bite_iq/features/splash/view/splash_screen.dart';
import 'package:bite_iq/features/water/view/water_screen.dart';
import 'package:bite_iq/features/water/water_binding.dart';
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

  static const String initial = Routes.splash;

  static final routes = [
    GetPage(name: Routes.splash, page: () => const SplashScreen()),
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
      name: Routes.notifications,
      page: () => const NotificationScreen(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.notificationSettings,
      page: () => const NotificationSettingsScreen(),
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
    GetPage(
      name: Routes.scanner,
      page: () => const Scanner(),
      binding: ScannerBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.history,
      page: () => const HistoryScreen(),
      binding: HistoryBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.analytics,
      page: () => const AnalyticsScreen(),
      binding: AnalyticsBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.water,
      page: () => const WaterScreen(),
      binding: WaterBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.goals,
      page: () => const GoalsScreen(),
      binding: GoalsBinding(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
