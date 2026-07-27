# BiteIQ

<p align="center">
  <img src="banner1.png" alt="BiteIQ Hero Banner" width="100%" />
</p>

**Smart, effortless nutrition tracking.**  
Log meals, hit your macros, and stay on top of your goals — powered by Flutter & Firebase.

`Flutter` · `Dart` · `Firebase (Auth + Firestore)` · `GetX` · `Android` · `iOS` · **Status: In Development**

---

## 📱 App Screenshots

<p align="center">
  <img src="1.jpeg" width="23%" alt="App Screenshot 1" />
  <img src="2.jpeg" width="23%" alt="App Screenshot 2" />
  <img src="3.jpeg" width="23%" alt="App Screenshot 3" />
  <img src="4.jpeg" width="23%" alt="App Screenshot 4" />
</p>

<details>
  <summary><b>📸 View More Screenshots (Click to Expand)</b></summary>
  <br>
  <p align="center">
    <img src="5.jpeg" width="23%" alt="App Screenshot 5" />
    <img src="6.jpeg" width="23%" alt="App Screenshot 6" />
    <img src="banner2.png" width="48%" alt="BiteIQ Feature Banner" />
  </p>
</details>

---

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