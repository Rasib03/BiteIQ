import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../data/models/meal_entry_model.dart';
import 'scanner_repository.dart';

class FirebaseScannerRepository implements ScannerRepository {
  final _db = FirebaseFirestore.instance;

  @override
  Future<void> logMeal(String uid, String dateId, MealEntryModel meal) async {
    final batch = _db.batch();

    final mealRef = _db
        .collection('users')
        .doc(uid)
        .collection('dailyLogs')
        .doc(dateId)
        .collection('meals')
        .doc(meal.id);

    batch.set(mealRef, meal.toFirestore());

    final logRef = _db
        .collection('users')
        .doc(uid)
        .collection('dailyLogs')
        .doc(dateId);

    batch.set(logRef, {
      'caloriesConsumed': FieldValue.increment(meal.calories),
      'proteinG': FieldValue.increment(meal.proteinG),
      'carbsG': FieldValue.increment(meal.carbsG),
      'fatG': FieldValue.increment(meal.fatG),
    }, SetOptions(merge: true));

    await batch.commit();
  }
}
