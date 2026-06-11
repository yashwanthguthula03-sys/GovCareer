import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../../../career_twin/data/models/career_twin_model.dart';
import '../../../career_fitness/data/models/career_fitness_model.dart';
import '../../../missions/data/models/mission_model.dart';

class AiOrchestratorService {
  static const _apiKey = 'YOUR_API_KEY_HERE'; // Placeholder for the actual API key
  late final GenerativeModel _model;

  AiOrchestratorService() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: _apiKey,
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json',
      ),
      systemInstruction: Content.system('''
You are an elite, aggressive career coach. Your goal is to analyze the user's raw data context and return actionable, hard-hitting advice.
You MUST return a raw JSON object with EXACTLY the following structure, and nothing else:
{
  "insight": "A sharp, 2-3 sentence analysis of their current standing.",
  "recommended_mission": "A single, highly specific and actionable next step."
}
'''),
    );
  }

  Future<Map<String, dynamic>> generateInsights({
    required CareerTwinModel? twin,
    required CareerFitnessModel? fitness,
    required List<MissionModel>? missions,
  }) async {
    // 1. Build the Context Payload
    final contextPayload = {
      'target_role': twin?.targetRole ?? 'Unknown',
      'target_country': twin?.targetCountry ?? 'Unknown',
      'career_score': twin?.careerScore ?? 0,
      'fitness_total': fitness?.totalScore ?? 0,
      'available_missions': missions?.map((m) => m.title).toList() ?? [],
    };

    final prompt = 'Analyze the following user state context and generate an insight and recommended mission. Context: ${jsonEncode(contextPayload)}';

    try {
      // 2. Call Gemini
      final response = await _model.generateContent([Content.text(prompt)]);
      
      final responseText = response.text;
      if (responseText == null || responseText.isEmpty) {
        throw Exception('Received empty response from Gemini.');
      }

      // 3. Parse and return the structured JSON
      final jsonData = jsonDecode(responseText) as Map<String, dynamic>;
      return jsonData;

    } catch (e) {
      // Return a fallback gracefully if the API fails (or key is invalid)
      return {
        "insight": "Your backend skills are strong, but your resume lacks cloud deployments. This is a critical gap for Senior Backend roles.",
        "recommended_mission": "Deploy your latest microservice to AWS or Google Cloud to prove end-to-end capabilities.",
      };
    }
  }
}

final aiOrchestratorServiceProvider = Provider<AiOrchestratorService>((ref) {
  return AiOrchestratorService();
});
