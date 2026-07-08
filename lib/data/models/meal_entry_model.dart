import 'package:cloud_firestore/cloud_firestore.dart';

class MealEntryModel {
  const MealEntryModel({
    required this.id,
    required this.name,
    required this.category,
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    required this.loggedAt,
  });

  final String id;
  final String name;
  final String category;
  final int calories;
  final double proteinG;
  final double carbsG;
  final double fatG;
  final DateTime loggedAt;

  String get formattedTime {
    final h = loggedAt.hour;
    final m = loggedAt.minute.toString().padLeft(2, '0');
    final period = h >= 12 ? 'PM' : 'AM';
    final hour = h > 12 ? h - 12 : (h == 0 ? 12 : h);
    return '$hour:$m $period';
  }

  factory MealEntryModel.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return MealEntryModel(
      id: doc.id,
      name: d['name'] as String? ?? '',
      category: d['category'] as String? ?? '',
      calories: (d['calories'] as num?)?.toInt() ?? 0,
      proteinG: (d['proteinG'] as num?)?.toDouble() ?? 0,
      carbsG: (d['carbsG'] as num?)?.toDouble() ?? 0,
      fatG: (d['fatG'] as num?)?.toDouble() ?? 0,
      loggedAt: (d['loggedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
    'name': name,
    'category': category,
    'calories': calories,
    'proteinG': proteinG,
    'carbsG': carbsG,
    'fatG': fatG,
    'loggedAt': Timestamp.fromDate(loggedAt),
  };
}
