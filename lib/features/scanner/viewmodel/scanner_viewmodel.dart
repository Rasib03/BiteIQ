import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../../../data/models/meal_entry_model.dart';
import '../../../data/models/nutrition_result_model.dart';
import '../provider/gemini_provider.dart';
import '../repository/scanner_repository.dart';

enum ScanState { idle, loading, result }

class ScannerViewmodel extends GetxController {
  ScannerViewmodel({
    required GeminiProvider geminiProvider,
    required ScannerRepository scannerRepository,
  }) : _gemini = geminiProvider,
       _repo = scannerRepository;

  final GeminiProvider _gemini;
  final ScannerRepository _repo;
  final ImagePicker _picker = ImagePicker();

final _scanState = ScanState.idle.obs;
  final _pickedFile = Rxn<File>();
  final _result = Rxn<NutritionResultModel>();
  final _errorMessage = RxnString();
  final _isLogging = false.obs;

ScanState get scanState => _scanState.value;
  File? get pickedFile => _pickedFile.value;
  NutritionResultModel? get result => _result.value;
  String? get errorMessage => _errorMessage.value;
  bool get isLogging => _isLogging.value;

  bool get isIdle => _scanState.value == ScanState.idle;
  bool get isLoading => _scanState.value == ScanState.loading;
  bool get hasResult => _scanState.value == ScanState.result;

Future<void> captureImageTapped({required int option}) async {
    try {
      final source = option == 1 ? ImageSource.camera : ImageSource.gallery;

      final picked = await _picker.pickImage(
        source: source,
        maxWidth: 1800,
        maxHeight: 1800,
        imageQuality: 85,
      );

      if (picked == null) return;

      _pickedFile.value = File(picked.path);
      await _analyse();
    } catch (e) {
      _errorMessage.value = 'Could not pick image: $e';
    }
  }

Future<void> _analyse() async {
    final file = _pickedFile.value;
    if (file == null) return;

    _scanState.value = ScanState.loading;
    _result.value = null;
    _errorMessage.value = null;

    try {
      final nutrition = await _gemini.analyse(file);
      _result.value = nutrition;
      _scanState.value = ScanState.result;
    } catch (e) {
      _errorMessage.value = 'Analysis failed. Please try again.\nDetail: $e';
      _scanState.value = ScanState.idle;
    }
  }

void updateServing(double grams) {
    final r = _result.value;
    if (r == null) return;
    _result.value = r.withServing(grams);
  }

Future<void> confirmAndLog() async {
    final r = _result.value;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (r == null || uid == null) return;

    _isLogging.value = true;
    try {
      final dateId = _todayId();
      final meal = MealEntryModel(
        id: const Uuid().v4(),
        name: r.dishName,
        category: _inferCategory(),
        calories: r.totalCalories,
        proteinG: r.totalProtein,
        carbsG: r.totalCarbs,
        fatG: r.totalFat,
        loggedAt: DateTime.now(),
      );

      await _repo.logMeal(uid, dateId, meal);

      Get.back();
      Get.snackbar(
        'Meal Logged',
        '${r.dishName} added to today\'s log.',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } catch (e) {
      _errorMessage.value = 'Failed to log meal: $e';
    } finally {
      _isLogging.value = false;
    }
  }

void reset() {
    _scanState.value = ScanState.idle;
    _pickedFile.value = null;
    _result.value = null;
    _errorMessage.value = null;
  }

static String _todayId() {
    final d = DateTime.now();
    return '${d.year}-${d.month.toString().padLeft(2, '0')}'
        '-${d.day.toString().padLeft(2, '0')}';
  }

static String _inferCategory() {
    final hour = DateTime.now().hour;
    if (hour < 11) return 'Breakfast';
    if (hour < 15) return 'Lunch';
    if (hour < 18) return 'Snack';
    return 'Dinner';
  }
}
