import '../../../data/models/daily_log_model.dart';
import '../../../data/models/meal_entry_model.dart';

abstract class HomeRepository {
  Stream<DailyLogModel> dailyLogStream(String uid, String dateId);
  Future<DailyLogModel?> fetchDailyLog(String uid, String dateId);
  Future<void> saveDailyLog(String uid, DailyLogModel log);
  Future<void> addWater(String uid, String dateId, double amountL);
  Stream<List<MealEntryModel>> todaysMealsStream(String uid, String dateId);
  Stream<List<DailyLogModel>> weeklyLogsStream(
    String uid,
    List<String> dateIds,
  );
}
