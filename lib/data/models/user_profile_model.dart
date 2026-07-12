import 'package:cloud_firestore/cloud_firestore.dart';

class UserProfileModel {
  const UserProfileModel({
    required this.uid,
    required this.displayName,
    required this.email,
    this.heightCm = 0,
    this.weightKg = 0,
    this.targetWeightKg = 0,
    this.dailyCalorieGoal = 2000,
    this.dailyWaterGoalL = 3.0,
    this.currentGoal = 'Maintain',
    this.currentGender = 'Male',
    this.streakDays = 0,
    this.mealsLogged = 0,
    this.waterGoalsDone = 0,
    this.totalCaloriesTracked = 0,
    this.createdAt,
  });

  final String uid;
  final String displayName;
  final String email;
  final double heightCm;
  final double weightKg;
  final double targetWeightKg;
  final int dailyCalorieGoal;
  final double dailyWaterGoalL;
  final String currentGoal;
  final String currentGender;
  final int streakDays;
  final int mealsLogged;
  final int waterGoalsDone;
  final int totalCaloriesTracked;
  final DateTime? createdAt;

  String get avatarInitials {
    final parts = displayName.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return displayName.isNotEmpty ? displayName[0].toUpperCase() : '?';
  }

  double get bmi {
    if (heightCm <= 0 || weightKg <= 0) return 0;
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  String get bmiLabel {
    final b = bmi;
    if (b <= 0) return '-';
    if (b < 18.5) return 'Underweight';
    if (b < 25) return 'Normal';
    if (b < 30) return 'Overweight';
    return 'Obese';
  }

  factory UserProfileModel.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return UserProfileModel(
      uid: doc.id,
      displayName: d['displayName'] as String? ?? '',
      email: d['email'] as String? ?? '',
      heightCm: (d['heightCm'] as num?)?.toDouble() ?? 0,
      weightKg: (d['weightKg'] as num?)?.toDouble() ?? 0,
      targetWeightKg: (d['targetWeightKg'] as num?)?.toDouble() ?? 0,
      dailyCalorieGoal: (d['dailyCalorieGoal'] as num?)?.toInt() ?? 2000,
      dailyWaterGoalL: (d['dailyWaterGoalL'] as num?)?.toDouble() ?? 3.0,
      currentGoal: d['currentGoal'] as String? ?? 'Maintain',
      currentGender: d['currentGender'] as String? ?? 'Male',
      streakDays: (d['streakDays'] as num?)?.toInt() ?? 0,
      mealsLogged: (d['mealsLogged'] as num?)?.toInt() ?? 0,
      waterGoalsDone: (d['waterGoalsDone'] as num?)?.toInt() ?? 0,
      totalCaloriesTracked: (d['totalCaloriesTracked'] as num?)?.toInt() ?? 0,
      createdAt: (d['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toFirestore() => {
    'displayName': displayName,
    'email': email,
    'heightCm': heightCm,
    'weightKg': weightKg,
    'targetWeightKg': targetWeightKg,
    'dailyCalorieGoal': dailyCalorieGoal,
    'dailyWaterGoalL': dailyWaterGoalL,
    'currentGoal': currentGoal,
    'currentGender': currentGender,
    'streakDays': streakDays,
    'mealsLogged': mealsLogged,
    'waterGoalsDone': waterGoalsDone,
    'totalCaloriesTracked': totalCaloriesTracked,
    'createdAt': createdAt != null
        ? Timestamp.fromDate(createdAt!)
        : FieldValue.serverTimestamp(),
  };

  UserProfileModel copyWith({
    String? displayName,
    String? email,
    double? heightCm,
    double? weightKg,
    double? targetWeightKg,
    int? dailyCalorieGoal,
    double? dailyWaterGoalL,
    String? currentGoal,
    String? currentGender,
    int? streakDays,
    int? mealsLogged,
    int? waterGoalsDone,
    int? totalCaloriesTracked,
  }) => UserProfileModel(
    uid: uid,
    displayName: displayName ?? this.displayName,
    email: email ?? this.email,
    heightCm: heightCm ?? this.heightCm,
    weightKg: weightKg ?? this.weightKg,
    targetWeightKg: targetWeightKg ?? this.targetWeightKg,
    dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
    dailyWaterGoalL: dailyWaterGoalL ?? this.dailyWaterGoalL,
    currentGoal: currentGoal ?? this.currentGoal,
    currentGender: currentGender ?? this.currentGender,
    streakDays: streakDays ?? this.streakDays,
    mealsLogged: mealsLogged ?? this.mealsLogged,
    waterGoalsDone: waterGoalsDone ?? this.waterGoalsDone,
    totalCaloriesTracked: totalCaloriesTracked ?? this.totalCaloriesTracked,
    createdAt: createdAt,
  );
}
