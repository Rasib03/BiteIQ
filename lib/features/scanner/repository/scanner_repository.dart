import '../../../data/models/meal_entry_model.dart';

abstract class ScannerRepository {
  Future<void> logMeal(String uid, String dateId, MealEntryModel meal);
}
