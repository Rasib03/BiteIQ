import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/daily_log_model.dart';
import '../../../data/models/meal_entry_model.dart';
import 'history_repository.dart';

class FirebaseHistoryRepository implements HistoryRepository {
  final _db = FirebaseFirestore.instance;

  DocumentReference _logDoc(String uid, String dateId) =>
      _db.collection('users').doc(uid).collection('dailyLogs').doc(dateId);

  CollectionReference _mealsCol(String uid, String dateId) => _db
      .collection('users')
      .doc(uid)
      .collection('dailyLogs')
      .doc(dateId)
      .collection('meals');

  @override
  Stream<List<MealEntryModel>> mealsForDate(String uid, String dateId) {
    return _mealsCol(uid, dateId)
        .orderBy('loggedAt', descending: false)
        .snapshots()
        .map(
          (snap) =>
              snap.docs.map((d) => MealEntryModel.fromFirestore(d)).toList(),
        );
  }

  @override
  Stream<DailyLogModel> logForDate(String uid, String dateId) {
    return _logDoc(uid, dateId).snapshots().map((doc) {
      if (!doc.exists) return DailyLogModel(dateId: dateId);
      return DailyLogModel.fromFirestore(doc);
    });
  }

  @override
  Future<List<DailyLogModel>> recentLogs(String uid, {int limit = 30}) async {
    final snap = await _db
        .collection('users')
        .doc(uid)
        .collection('dailyLogs')
        .orderBy(FieldPath.documentId, descending: true)
        .limit(limit)
        .get();
    return snap.docs.map((d) => DailyLogModel.fromFirestore(d)).toList();
  }
}
