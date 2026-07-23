import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

import '../../../data/models/nutrition_result_model.dart';

class GeminiProvider {
  GeminiProvider() {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    assert(apiKey.isNotEmpty, 'GEMINI_API_KEY is missing from .env');
    _model = GenerativeModel(
      model: 'gemini-3.5-flash',
      apiKey: apiKey,
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json',
        responseSchema: Schema(
          SchemaType.object,
          properties: {
            'dish_name': Schema(SchemaType.string),
            'confidence_score': Schema(SchemaType.number),
            'primary_ingredients': Schema(
              SchemaType.array,
              items: Schema(SchemaType.string),
            ),
            'estimated_macros_per_100g': Schema(
              SchemaType.object,
              properties: {
                'calories': Schema(SchemaType.integer),
                'protein_g': Schema(SchemaType.number),
                'carbs_g': Schema(SchemaType.number),
                'fat_g': Schema(SchemaType.number),
              },
              requiredProperties: ['calories', 'protein_g', 'carbs_g', 'fat_g'],
            ),
          },
          requiredProperties: [
            'dish_name',
            'primary_ingredients',
            'estimated_macros_per_100g',
          ],
        ),
      ),
    );
  }

  late final GenerativeModel _model;

  static const _prompt =
      'Identify this cooked dish. If it is a South Asian/Pakistani dish, be as '
      'specific as possible. Break down its primary ingredients and approximate '
      'its core macronutrients per 100 grams. Return valid JSON only.';

  Future<NutritionResultModel> analyse(File imageFile) async {
    final Uint8List imageBytes = await imageFile.readAsBytes();

    final response = await _model.generateContent([
      Content.multi([TextPart(_prompt), DataPart('image/jpeg', imageBytes)]),
    ]);

    final rawText = response.text ?? '';
    if (rawText.isEmpty) {
      throw Exception('Gemini returned an empty response.');
    }

    final Map<String, dynamic> json = jsonDecode(rawText);
    return NutritionResultModel.fromJson(json);
  }
}
