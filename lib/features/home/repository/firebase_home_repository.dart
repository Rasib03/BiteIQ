import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/daily_log_model.dart';
import '../../../data/models/meal_entry_model.dart';
import 'home_repository.dart';

class FirebaseHomeRepository implements HomeRepository {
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
  Stream<DailyLogModel> dailyLogStream(String uid, String dateId) {
    return _logDoc(uid, dateId).snapshots().map((doc) {
      if (!doc.exists) return DailyLogModel(dateId: dateId);
      return DailyLogModel.fromFirestore(doc);
    });
  }

  @override
  Future<DailyLogModel?> fetchDailyLog(String uid, String dateId) async {
    final doc = await _logDoc(uid, dateId).get();
    if (!doc.exists) return null;
    return DailyLogModel.fromFirestore(doc);
  }

  @override
  Future<void> saveDailyLog(String uid, DailyLogModel log) async {
    await _logDoc(
      uid,
      log.dateId,
    ).set(log.toFirestore(), SetOptions(merge: true));
  }

  @override
  Future<void> addWater(String uid, String dateId, double amountL) async {
    await _logDoc(
      uid,
      dateId,
    ).set({'waterL': FieldValue.increment(amountL)}, SetOptions(merge: true));
  }

  @override
  Stream<List<MealEntryModel>> todaysMealsStream(String uid, String dateId) {
    return _mealsCol(uid, dateId)
        .orderBy('loggedAt', descending: false)
        .snapshots()
        .map(
          (snap) =>
              snap.docs.map((d) => MealEntryModel.fromFirestore(d)).toList(),
        );
  }

  @override
  Stream<List<DailyLogModel>> weeklyLogsStream(
    String uid,
    List<String> dateIds,
  ) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('dailyLogs')
        .where(FieldPath.documentId, whereIn: dateIds)
        .snapshots()
        .map(
          (snap) =>
              snap.docs.map((d) => DailyLogModel.fromFirestore(d)).toList(),
        );
  }
}
