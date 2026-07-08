import 'package:cloud_firestore/cloud_firestore.dart';

class DailyLogModel {
  const DailyLogModel({
    required this.dateId,
    this.caloriesConsumed = 0,
    this.proteinG = 0,
    this.carbsG = 0,
    this.fatG = 0,
    this.waterL = 0,
  });

  final String dateId;
  final int caloriesConsumed;
  final double proteinG;
  final double carbsG;
  final double fatG;
  final double waterL;

  factory DailyLogModel.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return DailyLogModel(
      dateId: doc.id,
      caloriesConsumed: (d['caloriesConsumed'] as num?)?.toInt() ?? 0,
      proteinG: (d['proteinG'] as num?)?.toDouble() ?? 0,
      carbsG: (d['carbsG'] as num?)?.toDouble() ?? 0,
      fatG: (d['fatG'] as num?)?.toDouble() ?? 0,
      waterL: (d['waterL'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'caloriesConsumed': caloriesConsumed,
    'proteinG': proteinG,
    'carbsG': carbsG,
    'fatG': fatG,
    'waterL': waterL,
  };

  DailyLogModel copyWith({
    int? caloriesConsumed,
    double? proteinG,
    double? carbsG,
    double? fatG,
    double? waterL,
  }) => DailyLogModel(
    dateId: dateId,
    caloriesConsumed: caloriesConsumed ?? this.caloriesConsumed,
    proteinG: proteinG ?? this.proteinG,
    carbsG: carbsG ?? this.carbsG,
    fatG: fatG ?? this.fatG,
    waterL: waterL ?? this.waterL,
  );
}
