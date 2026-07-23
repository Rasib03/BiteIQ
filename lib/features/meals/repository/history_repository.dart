import '../../../data/models/daily_log_model.dart';
import '../../../data/models/meal_entry_model.dart';

abstract class HistoryRepository {

  Stream<List<MealEntryModel>> mealsForDate(String uid, String dateId);

Stream<DailyLogModel> logForDate(String uid, String dateId);

Future<List<DailyLogModel>> recentLogs(String uid, {int limit = 30});
}
