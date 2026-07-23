class NutritionResultModel {
  const NutritionResultModel({
    required this.dishName,
    required this.confidenceScore,
    required this.primaryIngredients,
    required this.caloriesPer100g,
    required this.proteinPer100g,
    required this.carbsPer100g,
    required this.fatPer100g,
    required this.servingGrams,
  });

  final String dishName;

  final double confidenceScore;

  final List<String> primaryIngredients;

  final int caloriesPer100g;
  final double proteinPer100g;
  final double carbsPer100g;
  final double fatPer100g;

  final double servingGrams;

  int get totalCalories => ((caloriesPer100g * servingGrams) / 100).round();
  double get totalProtein =>
      double.parse(((proteinPer100g * servingGrams) / 100).toStringAsFixed(1));
  double get totalCarbs =>
      double.parse(((carbsPer100g * servingGrams) / 100).toStringAsFixed(1));
  double get totalFat =>
      double.parse(((fatPer100g * servingGrams) / 100).toStringAsFixed(1));

  String get confidenceLabel {
    if (confidenceScore >= 0.75) return 'High';
    if (confidenceScore >= 0.45) return 'Medium';
    return 'Low';
  }

  NutritionResultModel withServing(double grams) => NutritionResultModel(
    dishName: dishName,
    confidenceScore: confidenceScore,
    primaryIngredients: primaryIngredients,
    caloriesPer100g: caloriesPer100g,
    proteinPer100g: proteinPer100g,
    carbsPer100g: carbsPer100g,
    fatPer100g: fatPer100g,
    servingGrams: grams,
  );

  factory NutritionResultModel.fromJson(Map<String, dynamic> json) {
    final macros = json['estimated_macros_per_100g'] as Map<String, dynamic>;
    return NutritionResultModel(
      dishName: json['dish_name'] as String? ?? 'Unknown dish',
      confidenceScore: (json['confidence_score'] as num?)?.toDouble() ?? 0.5,
      primaryIngredients:
          (json['primary_ingredients'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      caloriesPer100g: (macros['calories'] as num?)?.toInt() ?? 0,
      proteinPer100g: (macros['protein_g'] as num?)?.toDouble() ?? 0,
      carbsPer100g: (macros['carbs_g'] as num?)?.toDouble() ?? 0,
      fatPer100g: (macros['fat_g'] as num?)?.toDouble() ?? 0,
      servingGrams: 100.0,
    );
  }
}
