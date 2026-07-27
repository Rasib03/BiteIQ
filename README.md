# BiteIQ

**Smart, effortless nutrition tracking.**
Log meals, hit your macros, and stay on top of your goals — powered by Flutter & Firebase.

`Flutter` · `Dart` · `Firebase (Auth + Firestore)` · `GetX` · `Android` · `iOS` · **Status: In Development**

## Overview

**BiteIQ** is a mobile nutrition-tracking app that helps users log meals, monitor daily calorie and macro intake, track water consumption, and understand their eating patterns over time — all backed by a real-time Firebase backend.

It's built with a clean, feature-first **MVVM + Repository** architecture, making it easy to extend, test, and reason about as new capabilities (like AI-powered meal recognition) get layered in.

## ✨ Features

### Live

| Feature | Description |
|---|---|
| 🔐 **Authentication** | Email/password + Google Sign-In, with proper error handling and auto-provisioned user profiles |
| 📊 **Daily Dashboard** | Real-time calorie ring, macro breakdown (protein / carbs / fat vs. targets), and daily progress — streamed live from Firestore |
| 💧 **Water Tracker** | One-tap logging against a personalized daily hydration goal |
| 📅 **Weekly Summary** | 7-day rolling view of calorie goal adherence |
| 🧠 **Insight Card** | Contextual progress messages based on how close you are to your daily goal |
| 👤 **Profile & BMI** | Editable profile with height/weight tracking and automatic BMI calculation |
| 🌗 **Light / Dark Theme** | Full theme support out of the box |
| 🌍 **Localization-ready** | Centralized translation map (`.tr`) for easy multi-language support |

### In Progress

| Feature | Status |
|---|---|
| 📷 **Meal Scanning** | UI scaffolded (Scan button + Scanner tab); recognition engine (on-device TFLite vs. Vision LLM API) is under evaluation |
| 🕘 **Meal History** | Planned |
| 📈 **Nutrition Analytics** | Planned |
| 🔔 **Reminders / Notifications** | Planned |

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Dart ≥ 3.8.1) |
| State Management & DI | GetX |
| Backend | Firebase — Authentication, Cloud Firestore |
| Auth Providers | Email/Password, Google Sign-In |
| UI | Google Fonts, Flutter SVG, custom design system |

## 🏗️ Architecture

BiteIQ follows a **feature-first, clean architecture** approach: each feature owns its full vertical slice (repository → viewmodel → view), which keeps business logic, state, and UI cleanly separated and independently testable.

```
lib/
├── app/                 # Theming, routing, strings, translations, app-wide bindings
├── core/                # Shared widgets, custom exceptions, route middleware
├── data/
│   └── models/          # MealEntryModel, DailyLogModel, UserProfileModel
└── features/
    ├── authentication/  # Sign in, sign up, forgot password, Google sign-in
    ├── home/             # Dashboard: calories, macros, water, weekly summary
    ├── profile/          # View & edit profile, BMI
    ├── about/
    ├── help_support/
    └── privacy_policy/
```

Each feature module is structured as:

```
feature/
├── <feature>_binding.dart      # GetX dependency injection
├── repository/
│   ├── <feature>_repository.dart          # Abstract contract
│   └── firebase_<feature>_repository.dart # Firestore implementation
├── viewmodel/
│   └── <feature>_viewmodel.dart           # GetxController — reactive state (.obs / Rxn / RxList)
└── view/
    ├── <screen>.dart
    └── widgets/                            # Screen-specific widgets
```

Routes are centrally defined in `app/routes.dart`, protected by an `AuthMiddleware` that redirects unauthenticated users to the sign-in screen.

## 🔥 Firestore Data Model

```
users/{uid}
│   displayName, email, heightCm, weightKg, dailyCalorieGoal,
│   dailyWaterGoalL, currentGoal, streakDays, mealsLogged, ...
│
└── dailyLogs/{yyyy-MM-dd}
    │   caloriesConsumed, proteinG, carbsG, fatG, waterL
    │
    └── meals/{mealId}
            name, category, calories, proteinG, carbsG, fatG, loggedAt
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK ≥ 3.8.1
- A Firebase project (Authentication + Cloud Firestore enabled)
- Android Studio / Xcode for platform builds

### Setup

```bash
# 1. Clone the repo
git clone https://github.com/Rasib03/BiteIQ.git
cd BiteIQ

# 2. Install dependencies
flutter pub get

# 3. Connect your own Firebase project
#    (generates lib/firebase_options.dart + platform config files)
flutterfire configure

# 4. Run the app
flutter run
```

> **Note:** Enable **Email/Password** and **Google** sign-in providers in the Firebase console, and create a Cloud Firestore database in production or test mode.

## 🗺️ Roadmap

- [x] Authentication (Email/Password, Google Sign-In)
- [x] Home dashboard — calories, macros, water, weekly summary
- [x] Profile management + BMI
- [x] AI-powered meal scanning (photo → calorie/macro estimation)
- [x] Meal history screen
- [x] Nutrition analytics & trends
- [x] Reminders & notifications

## 👤 Author

**Muhammad Rasib**

- GitHub: [@Rasib03](https://github.com/Rasib03)
- LinkedIn: [linkedin.com/in/rasib03](https://linkedin.com/in/rasib03)
- Portfolio: [portfolio-rasib03.vercel.app](https://portfolio-rasib03.vercel.app)

## 📄 License

This project currently has no formal license attached. If you'd like it open for reuse, an [MIT License](https://choosealicense.com/licenses/mit/) is a common, permissive choice for portfolio projects — happy to add the `LICENSE` file if you want.

---

Made with 💚 and Flutter
