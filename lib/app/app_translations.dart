import 'package:get/get.dart';

/// Centralised localisation map for BiteIQ.
///
/// Usage in widgets:  Text('auth_sign_in'.tr)
/// Locale switching:  Get.updateLocale(const Locale('ur', 'PK'));
///
/// Key convention: <category>_<descriptor>
///   auth_*        → Authentication & Onboarding
///   nav_*         → Main Navigation labels
///   home_*        → Dashboard / Home screen
///   meal_*        → Meal Tracking
///   water_*       → Water Intake
///   macro_*       → Macronutrient labels
///   analytics_*   → Progress & Analytics
///   profile_*     → Profile screen headings / stats
///   settings_*    → App Settings tiles & subtitles
///   about_*       → About BiteIQ screen
///   help_*        → Help & Support screen
///   privacy_*     → Privacy Policy screen
///   common_*      → Shared / generic labels
///   validation_*  → Form validation messages
///   error_*       → Runtime error messages
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {'en_US': _en, 'ur_PK': _ur};

  // ═══════════════════════════════════════════════════════════════════════════
  // ENGLISH — en_US
  // ═══════════════════════════════════════════════════════════════════════════
  static const Map<String, String> _en = {
    // ── App Identity ────────────────────────────────────────────────────────
    'app_name': 'BiteIQ',
    'app_tagline': 'Eat smart. Live well.',
    'app_version_label': 'v1.0.0',
    'app_version_full': '1.0.0 (Build 100)',
    'app_platform': 'Flutter — iOS & Android',
    'app_developer_credit':
        'Designed and developed with passion by SystemTimes.',
    'app_copyright': '© 2026 SystemTimes. All rights reserved.',

    // ── Authentication — Sign In ─────────────────────────────────────────────
    'auth_sign_in': 'Sign In',
    'auth_welcome_back': 'Welcome back!',
    'auth_sign_in_subtitle':
        'Track your nutrition, hit your goals, and build healthier habits.',
    'auth_email_label': 'Email address',
    'auth_email_hint': 'you@example.com',
    'auth_password_label': 'Password',
    'auth_password_hint': 'Enter your password',
    'auth_forgot_password': 'Forgot password?',
    'auth_or_divider': 'OR',
    'auth_continue_google': 'Continue with Google',
    'auth_no_account': "Don't have an account? ",
    'auth_sign_up_link': 'Sign Up',

    // ── Authentication — Sign Up ─────────────────────────────────────────────
    'auth_sign_up': 'Sign Up',
    'auth_create_account': 'Create account',
    'auth_sign_up_subtitle': 'Join BiteIQ and start your journey.',
    'auth_full_name_label': 'Full name',
    'auth_full_name_hint': 'John Doe',
    'auth_confirm_password_label': 'Confirm password',
    'auth_confirm_password_hint': 'Re-enter your password',
    'auth_already_have_account': 'Already have an account? ',
    'auth_sign_in_link': 'Sign In',

    // ── Authentication — Forgot Password ────────────────────────────────────
    'auth_forgot_password_heading': 'Forgot password?',
    'auth_forgot_password_subtitle':
        "Enter your email and we'll send you a link to reset your password.",
    'auth_send_reset_link': 'Send reset link',
    'auth_back_to_sign_in': 'Back to Sign In',
    'auth_reset_link_sent': 'Reset link sent!',
    'auth_check_email': 'Check your inbox for password reset instructions.',

    // ── Validation ───────────────────────────────────────────────────────────
    'validation_field_required': 'This field is required.',
    'validation_email_invalid': 'Please enter a valid email address.',
    'validation_password_too_short': 'Password must be at least 8 characters.',
    'validation_passwords_no_match': 'Passwords do not match.',

    // ── Common / Shared ──────────────────────────────────────────────────────
    'common_loading': 'Loading...',
    'common_retry': 'Retry',
    'common_cancel': 'Cancel',
    'common_confirm': 'Confirm',
    'common_save': 'Save',
    'common_next': 'Next',
    'common_back': 'Back',
    'common_skip': 'Skip',
    'common_done': 'Done',
    'common_see_all': 'See All',
    'common_send_email': 'Send Email',
    'common_today': 'Today',

    // ── Error Messages ───────────────────────────────────────────────────────
    'error_generic': 'Something went wrong. Please try again.',
    'error_network': 'No internet connection. Check your network.',
    'error_session_expired': 'Your session has expired. Sign in again.',

    // ── Main Navigation ──────────────────────────────────────────────────────
    'nav_home': 'Home',
    'nav_scanner': 'Scanner',
    'nav_history': 'History',
    'nav_profile': 'Profile',

    // ── Home / Dashboard ─────────────────────────────────────────────────────
    'home_good_morning': 'Good Morning',
    'home_good_afternoon': 'Good Afternoon',
    'home_good_evening': 'Good Evening',
    'home_today_progress': "Today's Progress",
    'home_ai_insight': 'AI Insight',
    'home_weekly_summary': 'Weekly Summary',
    'home_quick_actions': 'Quick Actions',

    // ── Meal Tracking ────────────────────────────────────────────────────────
    'meal_tracking': 'Meal Tracking',
    'meal_todays_meals': "Today's Meals",
    'meal_scan': 'Scan Meal',
    'meal_history': 'Meal History',
    'meal_log_entry': 'Log a Meal',
    'meal_breakfast': 'Breakfast',
    'meal_lunch': 'Lunch',
    'meal_dinner': 'Dinner',
    'meal_snack': 'Snack',
    'meal_add': 'Add Meal',
    'meal_calories': 'Calories',
    'meal_serving_size': 'Serving Size',
    'meal_food_name': 'Food Name',
    'meal_search_food': 'Search food…',

    // ── Macronutrients ───────────────────────────────────────────────────────
    'macro_macronutrients': 'Macronutrients',
    'macro_protein': 'Protein',
    'macro_carbs': 'Carbs',
    'macro_fat': 'Fat',
    'macro_fiber': 'Fiber',
    'macro_sugar': 'Sugar',
    'macro_sodium': 'Sodium',

    // ── Water Intake ─────────────────────────────────────────────────────────
    'water_intake': 'Water Intake',
    'water_tracker': 'Water',
    'water_add': '+ Add Water',
    'water_daily_goal': 'Daily Water Goal',
    'water_consumed': 'Consumed',
    'water_remaining': 'Remaining',
    'water_glasses': 'Glasses',
    'water_litres': 'Litres',

    // ── Calories ─────────────────────────────────────────────────────────────
    'cal_consumed': 'Consumed',
    'cal_remaining': 'Remaining',
    'cal_goal': 'Goal',
    'cal_kcal': 'kcal',
    'cal_daily_goal': 'Calorie Goal',
    'cal_total': 'Calories',

    // ── Analytics ────────────────────────────────────────────────────────────
    'analytics_title': 'Analytics',
    'analytics_progress': 'Progress',
    'analytics_weekly': 'Weekly',
    'analytics_monthly': 'Monthly',
    'analytics_trends': 'Trends',

    // ── Home extras ──────────────────────────────────────────────────────────
    'home_daily_overview': "Here's your daily overview",
    'home_progress_done': 'done',
    'home_water_to_goal': 'L more to reach goal',
    'home_no_meals': 'No meals logged today yet.',
    'home_try_different_email': 'Try a different email',

    // ── Edit Profile ─────────────────────────────────────────────────────────
    'edit_profile_title': 'Edit Profile',
    'edit_profile_save': 'Save',
    'edit_profile_save_changes': 'Save Changes',
    'edit_section_personal_info': 'Personal Info',
    'edit_section_body': 'Body Measurements',
    'edit_section_goals': 'Goals & Nutrition',
    'edit_field_full_name': 'Full Name',
    'edit_field_height': 'Height',
    'edit_field_current_weight': 'Current Weight',
    'edit_field_target_weight': 'Target Weight',
    'edit_field_calorie_goal': 'Daily Calorie Goal',
    'edit_field_water_goal': 'Daily Water Goal',
    'edit_field_current_goal': 'Current Goal',
    'edit_field_gender': 'Gender',

    // ── Profile ──────────────────────────────────────────────────────────────
    'profile_title': 'Profile',
    'profile_edit': 'Edit Profile',
    'profile_personal_info': 'Personal Information',
    'profile_health_summary': 'Health Summary',
    'profile_height': 'Height',
    'profile_weight': 'Weight',
    'profile_bmi': 'BMI',
    'profile_my_goals': 'My Goals',
    'profile_current_goal': 'Current Goal',
    'profile_target_weight': 'Target Weight',
    'profile_water_goal': 'Water Goal',
    'profile_achievements': 'Achievements',
    'profile_streak': 'Streak',
    'profile_meals_logged': 'Meals Logged',
    'profile_water_goals': 'Water Goals',
    'profile_logout': 'Log Out',
    'profile_delete_account': 'Delete Account',
    'profile_delete_confirm_title': 'Delete Account',
    'profile_delete_confirm_body':
        'This will permanently delete your account and all data. This cannot be undone.',

    // ── Settings Tiles ───────────────────────────────────────────────────────
    'settings_title': 'Settings',
    'settings_notifications': 'Notification Settings',
    'settings_notifications_subtitle': 'Meal reminders, water alerts',
    'settings_dark_mode': 'Dark Mode',
    'settings_dark_mode_subtitle': 'Switch between light and dark theme',
    'settings_language': 'Language',
    'settings_language_english': 'English',
    'settings_language_urdu': 'Urdu',
    'settings_privacy_policy': 'Privacy Policy',
    'settings_help_support': 'Help & Support',
    'settings_about': 'About BiteIQ',

    // ── About BiteIQ Screen ──────────────────────────────────────────────────
    'about_title': 'About BiteIQ',
    'about_overview_heading': 'App Overview',
    'about_overview_body':
        'Welcome to BiteIQ—your intelligent companion for smarter, healthier '
        'nutrition. BiteIQ is designed to take the guesswork out of your daily '
        'diet by helping you track your meals, monitor your hydration, and '
        'understand your nutritional habits with absolute clarity. Our mission '
        'is to empower you to reach your fitness goals, build sustainable '
        'routines, and make informed choices every single time you take a bite.',
    'about_features_heading': 'Key Features',
    'about_feature_meal_title': 'Intelligent Meal Tracking',
    'about_feature_meal_subtitle':
        'Log your daily meals effortlessly and track macro/micronutrient distributions.',
    'about_feature_reminders_title': 'Smart Reminders',
    'about_feature_reminders_subtitle':
        'Timely alerts ensure you never miss a meal or forget to hit your daily water intake goals.',
    'about_feature_theme_title': 'Adaptive Theme Support',
    'about_feature_theme_subtitle':
        'Fully optimized for both Light and Dark modes to stay easy on your eyes at any time of day.',
    'about_version_heading': 'Version Information',
    'about_version_app_name': 'App Name',
    'about_version_version': 'Version',
    'about_version_platform': 'Platform',

    // ── Help & Support Screen ────────────────────────────────────────────────
    'help_title': 'Help & Support',
    'help_hero_heading': "We're here to help",
    'help_hero_subtitle':
        'Browse our FAQs or reach the SystemTimes team directly.',
    'help_faq_heading': 'Frequently Asked Questions',
    'help_faq1_question': 'How do I change the app theme manually?',
    'help_faq1_answer':
        'Go to your Profile settings, locate the "Dark Mode" tile, and toggle '
        'the switch to flip instantly between light and dark backgrounds.',
    'help_faq2_question': 'Will I lose my data if I close the application?',
    'help_faq2_answer':
        'No. BiteIQ utilizes secure centralized authentication and synchronized '
        'real-time state management to ensure your daily logs are safe and persistent.',
    'help_faq3_question': 'How do I adjust my meal or water alert timings?',
    'help_faq3_answer':
        'Tap on "Notification Settings" inside your profile screen to customize '
        'your push notification preferences.',
    'help_contact_heading': 'Contact Support',
    'help_contact_body':
        'Still having trouble or want to report a bug? The team at SystemTimes '
        'is here to help you optimize your experience.',
    'help_contact_email_label': 'Email Support',
    'help_contact_email_value': 'rasib.dev03@gmail.com',
    'help_contact_response_label': 'Response Time',
    'help_contact_response_value': '24 – 48 hours',
    'help_email_snackbar': 'Email us at rasib.dev03@gmail.com',

    // ── Privacy Policy Screen ────────────────────────────────────────────────
    'privacy_title': 'Privacy Policy',
    'privacy_last_updated': 'Last Updated: July 2026',
    'privacy_intro':
        'Your privacy is critically important to us. This Privacy Policy outlines '
        'how SystemTimes handles, stores, and protects your information when you '
        'use the BiteIQ mobile application.',
    'privacy_s1_title': 'Information Collection & Use',
    'privacy_s1_p1_heading': 'Account Information',
    'privacy_s1_p1_body':
        'When you log in, we store standard authentication credentials securely '
        'via our centralized middleware to identify your profile.',
    'privacy_s1_p2_heading': 'Health & Dietary Data',
    'privacy_s1_p2_body':
        'Any information you input—such as daily meal entries, water tracking '
        'logs, and metric preferences—is saved securely to your personal account '
        'profile so you can view your progress over time.',
    'privacy_s2_title': 'Data Security & Storage',
    'privacy_s2_p1_body':
        'We employ secure database architectures and strict security filters to '
        'prevent unauthorized access, alteration, or disclosure of your data. '
        'Your local app state and offline configurations are cached securely on '
        'your device using encrypted local memory.',
    'privacy_s3_title': 'Third-Party Services',
    'privacy_s3_p1_body':
        'SystemTimes does not sell, trade, or rent your personal identification '
        'information to third parties. We only utilize industry-standard, secure '
        'backend cloud infrastructure to safely store your synced application data.',
    'privacy_s4_title': 'Your Consent & Data Deletion',
    'privacy_s4_p1_body':
        'By utilizing the BiteIQ mobile application, you hereby consent to our '
        'Privacy Policy and agree to its terms. If you have questions regarding '
        'your data or wish to request data deletion, please contact us directly '
        'at rasib.dev03@gmail.com.',
  };

  // ═══════════════════════════════════════════════════════════════════════════
  // URDU — ur_PK
  // ═══════════════════════════════════════════════════════════════════════════
  static const Map<String, String> _ur = {
    // ── App Identity ────────────────────────────────────────────────────────
    'app_name': 'بائٹ آئی کیو',
    'app_tagline': 'سمارٹ کھائیں۔ صحت مند رہیں۔',
    'app_version_label': 'v1.0.0',
    'app_version_full': '1.0.0 (بلڈ 100)',
    'app_platform': 'فلٹر — iOS اور Android',
    'app_developer_credit':
        'SystemTimes کی جانب سے محبت کے ساتھ ڈیزائن اور تیار کردہ۔',
    'app_copyright': '© 2026 SystemTimes۔ جملہ حقوق محفوظ ہیں۔',

    // ── Authentication — Sign In ─────────────────────────────────────────────
    'auth_sign_in': 'لاگ اِن',
    'auth_welcome_back': 'خوش آمدید!',
    'auth_sign_in_subtitle':
        'اپنی غذائیت ٹریک کریں، اہداف حاصل کریں، اور صحت مند عادات اپنائیں۔',
    'auth_email_label': 'ای میل پتہ',
    'auth_email_hint': 'آپ کی ای میل',
    'auth_password_label': 'پاس ورڈ',
    'auth_password_hint': 'پاس ورڈ درج کریں',
    'auth_forgot_password': 'پاس ورڈ بھول گئے؟',
    'auth_or_divider': 'یا',
    'auth_continue_google': 'Google سے جاری رکھیں',
    'auth_no_account': 'اکاؤنٹ نہیں ہے؟ ',
    'auth_sign_up_link': 'سائن اَپ',

    // ── Authentication — Sign Up ─────────────────────────────────────────────
    'auth_sign_up': 'سائن اَپ',
    'auth_create_account': 'اکاؤنٹ بنائیں',
    'auth_sign_up_subtitle': 'BiteIQ میں شامل ہوں اور اپنا سفر شروع کریں۔',
    'auth_full_name_label': 'پورا نام',
    'auth_full_name_hint': 'احمد علی',
    'auth_confirm_password_label': 'پاس ورڈ کی تصدیق',
    'auth_confirm_password_hint': 'پاس ورڈ دوبارہ درج کریں',
    'auth_already_have_account': 'پہلے سے اکاؤنٹ ہے؟ ',
    'auth_sign_in_link': 'لاگ اِن',

    // ── Authentication — Forgot Password ────────────────────────────────────
    'auth_forgot_password_heading': 'پاس ورڈ بھول گئے؟',
    'auth_forgot_password_subtitle':
        'اپنی ای میل درج کریں اور ہم آپ کو پاس ورڈ ری سیٹ کا لنک بھیجیں گے۔',
    'auth_send_reset_link': 'ری سیٹ لنک بھیجیں',
    'auth_back_to_sign_in': 'لاگ اِن پر واپس جائیں',
    'auth_reset_link_sent': 'ری سیٹ لنک بھیج دیا گیا!',
    'auth_check_email':
        'پاس ورڈ ری سیٹ کی ہدایات کے لیے اپنا ان باکس چیک کریں۔',

    // ── Validation ───────────────────────────────────────────────────────────
    'validation_field_required': 'یہ فیلڈ ضروری ہے۔',
    'validation_email_invalid': 'براہ کرم درست ای میل پتہ درج کریں۔',
    'validation_password_too_short': 'پاس ورڈ کم از کم 8 حروف کا ہونا چاہیے۔',
    'validation_passwords_no_match': 'پاس ورڈ مطابقت نہیں رکھتے۔',

    // ── Common / Shared ──────────────────────────────────────────────────────
    'common_loading': 'لوڈ ہو رہا ہے...',
    'common_retry': 'دوبارہ کوشش کریں',
    'common_cancel': 'منسوخ',
    'common_confirm': 'تصدیق کریں',
    'common_save': 'محفوظ کریں',
    'common_next': 'آگے',
    'common_back': 'پیچھے',
    'common_skip': 'چھوڑیں',
    'common_done': 'مکمل',
    'common_see_all': 'سب دیکھیں',
    'common_send_email': 'ای میل بھیجیں',
    'common_today': 'آج',

    // ── Error Messages ───────────────────────────────────────────────────────
    'error_generic': 'کچھ غلط ہو گیا۔ دوبارہ کوشش کریں۔',
    'error_network': 'انٹرنیٹ کنکشن نہیں ہے۔ اپنا نیٹ ورک چیک کریں۔',
    'error_session_expired': 'آپ کا سیشن ختم ہو گیا ہے۔ دوبارہ لاگ اِن کریں۔',

    // ── Main Navigation ──────────────────────────────────────────────────────
    'nav_home': 'ہوم',
    'nav_scanner': 'اسکینر',
    'nav_history': 'تاریخ',
    'nav_profile': 'پروفائل',

    // ── Home / Dashboard ─────────────────────────────────────────────────────
    'home_good_morning': 'صبح بخیر',
    'home_good_afternoon': 'دوپہر بخیر',
    'home_good_evening': 'شام بخیر',
    'home_today_progress': 'آج کی پیش رفت',
    'home_ai_insight': 'AI تجزیہ',
    'home_weekly_summary': 'ہفتہ وار خلاصہ',
    'home_quick_actions': 'فوری اقدامات',

    // ── Meal Tracking ────────────────────────────────────────────────────────
    'meal_tracking': 'کھانے کا ریکارڈ',
    'meal_todays_meals': 'آج کے کھانے',
    'meal_scan': 'کھانا اسکین کریں',
    'meal_history': 'کھانوں کی تاریخ',
    'meal_log_entry': 'کھانا درج کریں',
    'meal_breakfast': 'ناشتہ',
    'meal_lunch': 'دوپہر کا کھانا',
    'meal_dinner': 'رات کا کھانا',
    'meal_snack': 'اسنیک',
    'meal_add': 'کھانا شامل کریں',
    'meal_calories': 'حراروں کی تعداد',
    'meal_serving_size': 'سرونگ کا حجم',
    'meal_food_name': 'خوراک کا نام',
    'meal_search_food': 'خوراک تلاش کریں…',

    // ── Macronutrients ───────────────────────────────────────────────────────
    'macro_macronutrients': 'میکرو نیوٹرینٹس',
    'macro_protein': 'پروٹین',
    'macro_carbs': 'کاربوہائیڈریٹ',
    'macro_fat': 'چربی',
    'macro_fiber': 'فائبر',
    'macro_sugar': 'شکر',
    'macro_sodium': 'سوڈیم',

    // ── Water Intake ─────────────────────────────────────────────────────────
    'water_intake': 'پانی کی مقدار',
    'water_tracker': 'پانی',
    'water_add': '+ پانی شامل کریں',
    'water_daily_goal': 'روزانہ پانی کا ہدف',
    'water_consumed': 'پیا گیا',
    'water_remaining': 'باقی',
    'water_glasses': 'گلاس',
    'water_litres': 'لیٹر',

    // ── Calories ─────────────────────────────────────────────────────────────
    'cal_consumed': 'کھایا گیا',
    'cal_remaining': 'باقی',
    'cal_goal': 'ہدف',
    'cal_kcal': 'کیلو کیلوری',
    'cal_daily_goal': 'حراروں کا ہدف',
    'cal_total': 'حرارے',

    // ── Analytics ────────────────────────────────────────────────────────────
    'analytics_title': 'تجزیات',
    'analytics_progress': 'پیش رفت',
    'analytics_weekly': 'ہفتہ وار',
    'analytics_monthly': 'ماہانہ',
    'analytics_trends': 'رجحانات',

    // ── Home extras ──────────────────────────────────────────────────────────
    'home_daily_overview': 'آج کا مختصر جائزہ',
    'home_progress_done': 'مکمل',
    'home_water_to_goal': 'لیٹر ہدف تک باقی',
    'home_no_meals': 'آج ابھی تک کوئی کھانا درج نہیں کیا گیا۔',
    'home_try_different_email': 'مختلف ای میل آزمائیں',

    // ── Edit Profile ─────────────────────────────────────────────────────────
    'edit_profile_title': 'پروفائل ترمیم کریں',
    'edit_profile_save': 'محفوظ کریں',
    'edit_profile_save_changes': 'تبدیلیاں محفوظ کریں',
    'edit_section_personal_info': 'ذاتی معلومات',
    'edit_section_body': 'جسمانی پیمائش',
    'edit_section_goals': 'اہداف اور غذائیت',
    'edit_field_full_name': 'پورا نام',
    'edit_field_height': 'قد',
    'edit_field_current_weight': 'موجودہ وزن',
    'edit_field_target_weight': 'ہدف وزن',
    'edit_field_calorie_goal': 'روزانہ حراروں کا ہدف',
    'edit_field_water_goal': 'روزانہ پانی کا ہدف',
    'edit_field_current_goal': 'موجودہ ہدف',
    'edit_field_gender': 'جنس',

    // ── Profile ──────────────────────────────────────────────────────────────
    'profile_title': 'پروفائل',
    'profile_edit': 'پروفائل ترمیم کریں',
    'profile_personal_info': 'ذاتی معلومات',
    'profile_health_summary': 'صحت کا خلاصہ',
    'profile_height': 'قد',
    'profile_weight': 'وزن',
    'profile_bmi': 'BMI',
    'profile_my_goals': 'میرے اہداف',
    'profile_current_goal': 'موجودہ ہدف',
    'profile_target_weight': 'ہدف وزن',
    'profile_water_goal': 'پانی کا ہدف',
    'profile_achievements': 'کامیابیاں',
    'profile_streak': 'سلسلہ',
    'profile_meals_logged': 'درج شدہ کھانے',
    'profile_water_goals': 'پانی کے اہداف',
    'profile_logout': 'لاگ آؤٹ',
    'profile_delete_account': 'اکاؤنٹ حذف کریں',
    'profile_delete_confirm_title': 'اکاؤنٹ حذف کریں',
    'profile_delete_confirm_body':
        'اس سے آپ کا اکاؤنٹ اور تمام ڈیٹا مستقل طور پر حذف ہو جائے گا۔ یہ عمل واپس نہیں ہو سکتا۔',

    // ── Settings Tiles ───────────────────────────────────────────────────────
    'settings_title': 'سیٹنگز',
    'settings_notifications': 'اطلاع کی ترتیبات',
    'settings_notifications_subtitle': 'کھانے کے یاد دہانی، پانی کے الرٹ',
    'settings_dark_mode': 'ڈارک موڈ',
    'settings_dark_mode_subtitle': 'لائٹ اور ڈارک تھیم کے درمیان تبدیل کریں',
    'settings_language': 'زبان',
    'settings_language_english': 'English',
    'settings_language_urdu': 'اردو',
    'settings_privacy_policy': 'رازداری کی پالیسی',
    'settings_help_support': 'مدد اور سپورٹ',
    'settings_about': 'BiteIQ کے بارے میں',

    // ── About BiteIQ Screen ──────────────────────────────────────────────────
    'about_title': 'BiteIQ کے بارے میں',
    'about_overview_heading': 'ایپ کا تعارف',
    'about_overview_body':
        'BiteIQ میں خوش آمدید — آپ کی صحت مند غذائیت کا ذہین ساتھی۔ BiteIQ آپ کی روزانہ کی خوراک سے اندازہ لگانے کی ضرورت ختم کرتا ہے؛ کھانوں کا ریکارڈ رکھنا، پانی کی نگرانی، اور غذائی عادات کو واضح طور پر سمجھنا ممکن بناتا ہے۔ ہمارا مقصد آپ کو فٹنس اہداف حاصل کرنے، پائیدار معمولات بنانے، اور ہر نوالے میں باخبر انتخاب کرنے کا اختیار دینا ہے۔',
    'about_features_heading': 'اہم خصوصیات',
    'about_feature_meal_title': 'ذہین کھانا ٹریکنگ',
    'about_feature_meal_subtitle':
        'روزانہ کے کھانے آسانی سے درج کریں اور میکرو/مائیکرو نیوٹرینٹ کا تجزیہ کریں۔',
    'about_feature_reminders_title': 'اسمارٹ یاد دہانی',
    'about_feature_reminders_subtitle':
        'بروقت الرٹس یقینی بناتے ہیں کہ آپ کبھی کھانا نہ چھوڑیں اور روزانہ پانی کا ہدف پورا کریں۔',
    'about_feature_theme_title': 'موافق تھیم سپورٹ',
    'about_feature_theme_subtitle':
        'لائٹ اور ڈارک دونوں موڈز کے لیے مکمل طور پر بہتر بنایا گیا — دن کے کسی بھی وقت آنکھوں کو آرام دہ۔',
    'about_version_heading': 'ورژن کی معلومات',
    'about_version_app_name': 'ایپ کا نام',
    'about_version_version': 'ورژن',
    'about_version_platform': 'پلیٹ فارم',

    // ── Help & Support Screen ────────────────────────────────────────────────
    'help_title': 'مدد اور سپورٹ',
    'help_hero_heading': 'ہم آپ کی مدد کے لیے حاضر ہیں',
    'help_hero_subtitle':
        'اکثر پوچھے گئے سوالات دیکھیں یا SystemTimes ٹیم سے براہ راست رابطہ کریں۔',
    'help_faq_heading': 'اکثر پوچھے گئے سوالات',
    'help_faq1_question': 'ایپ کی تھیم دستی طور پر کیسے تبدیل کروں؟',
    'help_faq1_answer':
        'پروفائل سیٹنگز میں جائیں، "ڈارک موڈ" والا آپشن تلاش کریں، اور سوئچ کو ٹوگل کریں — لائٹ اور ڈارک پس منظر فوری بدل جائے گا۔',
    'help_faq2_question': 'کیا ایپ بند کرنے سے میرا ڈیٹا ضائع ہو جائے گا؟',
    'help_faq2_answer':
        'نہیں۔ BiteIQ محفوظ مرکزی توثیق اور ہم وقت ریئل ٹائم اسٹیٹ مینجمنٹ استعمال کرتا ہے جو یقینی بناتا ہے کہ آپ کے روزانہ کے لاگز محفوظ اور مستقل رہیں۔',
    'help_faq3_question': 'کھانے یا پانی کے الرٹ کا وقت کیسے تبدیل کروں؟',
    'help_faq3_answer':
        'پروفائل اسکرین میں "اطلاع کی ترتیبات" پر ٹیپ کریں اور اپنی پش اطلاعات کو اپنی مرضی کے مطابق ترتیب دیں۔',
    'help_contact_heading': 'سپورٹ سے رابطہ',
    'help_contact_body':
        'ابھی بھی پریشانی ہے یا کوئی خرابی رپورٹ کرنا چاہتے ہیں؟ SystemTimes ٹیم آپ کے تجربے کو بہتر بنانے کے لیے یہاں موجود ہے۔',
    'help_contact_email_label': 'ای میل سپورٹ',
    'help_contact_email_value': 'rasib.dev03@gmail.com',
    'help_contact_response_label': 'جواب کا وقت',
    'help_contact_response_value': '24 سے 48 گھنٹے',
    'help_email_snackbar': 'ہمیں ای میل کریں: rasib.dev03@gmail.com',

    // ── Privacy Policy Screen ────────────────────────────────────────────────
    'privacy_title': 'رازداری کی پالیسی',
    'privacy_last_updated': 'آخری تازہ کاری: جولائی 2026',
    'privacy_intro':
        'آپ کی رازداری ہمارے لیے انتہائی اہم ہے۔ یہ پالیسی بیان کرتی ہے کہ SystemTimes BiteIQ موبائل ایپلیکیشن استعمال کرتے وقت آپ کی معلومات کو کس طرح استعمال، محفوظ اور تحفظ فراہم کرتا ہے۔',
    'privacy_s1_title': 'معلومات کا اجتماع اور استعمال',
    'privacy_s1_p1_heading': 'اکاؤنٹ کی معلومات',
    'privacy_s1_p1_body':
        'جب آپ لاگ اِن کرتے ہیں، ہم آپ کے پروفائل کی شناخت کے لیے توثیقی معلومات کو اپنے مرکزی سسٹم کے ذریعے محفوظ طریقے سے اسٹور کرتے ہیں۔',
    'privacy_s1_p2_heading': 'صحت و غذائی ڈیٹا',
    'privacy_s1_p2_body':
        'آپ کی درج کردہ تمام معلومات — جیسے روزانہ کے کھانوں کا اندراج، پانی کا ریکارڈ، اور ترجیحی پیمائشیں — آپ کے ذاتی اکاؤنٹ پروفائل میں محفوظ طریقے سے سیو ہوتی ہیں تاکہ آپ اپنی پیش رفت دیکھ سکیں۔',
    'privacy_s2_title': 'ڈیٹا سیکیورٹی اور اسٹوریج',
    'privacy_s2_p1_body':
        'ہم محفوظ ڈیٹا بیس آرکیٹیکچر اور سخت سیکیورٹی فلٹرز استعمال کرتے ہیں تاکہ آپ کے ڈیٹا تک غیر مجاز رسائی، ترمیم یا انکشاف کو روکا جا سکے۔ آپ کی لوکل ایپ حالت اور آف لائن ترتیبات انکرپٹڈ مقامی میموری میں محفوظ طریقے سے کیش ہوتی ہیں۔',
    'privacy_s3_title': 'فریق ثالث کی خدمات',
    'privacy_s3_p1_body':
        'SystemTimes آپ کی ذاتی معلومات کسی بھی فریق ثالث کو نہیں بیچتا، تجارت کرتا ہے اور نہ ہی کرائے پر دیتا ہے۔ ہم صرف صنعتی معیار کے محفوظ بیک اینڈ کلاؤڈ انفراسٹرکچر کا استعمال کرتے ہیں تاکہ آپ کا ڈیٹا محفوظ طریقے سے اسٹور کیا جا سکے۔',
    'privacy_s4_title': 'آپ کی رضامندی اور ڈیٹا کا خاتمہ',
    'privacy_s4_p1_body':
        'BiteIQ موبائل ایپلیکیشن استعمال کر کے آپ ہماری رازداری کی پالیسی اور اس کی شرائط سے اتفاق کرتے ہیں۔ اگر آپ کے ڈیٹا کے بارے میں کوئی سوال ہو یا آپ ڈیٹا حذف کروانا چاہتے ہوں تو براہ کرم براہ راست rasib.dev03@gmail.com پر رابطہ کریں۔',
  };
}
