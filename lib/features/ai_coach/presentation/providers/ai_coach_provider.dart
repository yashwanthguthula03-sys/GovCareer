import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/core/network/supabase_provider.dart';
import 'package:careeros_mobile/models/chat_message.dart';
import 'package:careeros_mobile/services/database_service.dart';
import 'package:careeros_mobile/domain/entities/user_profile.dart';
import 'package:careeros_mobile/domain/entities/skill_progress.dart';
import 'package:careeros_mobile/domain/entities/mission_entity.dart';

part 'ai_coach_provider.g.dart';

@riverpod
class AICoachNotifier extends _$AICoachNotifier {
  bool _isLoading = false;

  @override
  Future<List<ChatMessage>> build() async {
    final history = await DatabaseService.getChatHistory();
    if (history.isEmpty) {
      final welcomeMessage = ChatMessage()
        ..text = "Hi, I'm your Career AI. How can I help you accelerate your growth today?"
        ..isUser = false
        ..timestamp = DateTime.now();
      await DatabaseService.saveMessage(welcomeMessage);
      return [welcomeMessage];
    }
    return history;
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || _isLoading) return;

    _isLoading = true;

    // 1. Add user message instantly to local DB and UI (Optimistic UI)
    final userMessage = ChatMessage()
      ..text = text
      ..isUser = true
      ..timestamp = DateTime.now();
      
    await DatabaseService.saveMessage(userMessage);
    state = AsyncValue.data([...state.value ?? [], userMessage]);

    try {
      // 2. Format entire history array into Google's Generative AI `Content` spec
      final contents = (state.value ?? []).map((msg) => {
        "role": msg.isUser ? "user" : "model",
        "parts": [{"text": msg.text}]
      }).toList();

      // 3. Inject Domain Entity Context to prevent AI Hallucination
      final userProfile = UserProfile(
        id: "123",
        name: "Yashwanth",
        targetRole: "Backend Engineer",
        currentStage: "3rd-year university student",
        academicTimeline: "targeting 2027 graduation",
      );

      final skillProgress = [
        SkillProgress(skillName: "Java", completionPercentage: 80, validationSource: "Assessment", confidenceLevel: "High"),
        SkillProgress(skillName: "Spring Boot", completionPercentage: 30, validationSource: "GitHub", confidenceLevel: "Medium"),
      ];

      final currentBottleneck = MissionEntity(
        id: "m1",
        title: "Build CRUD API using Spring Boot",
        bottleneckId: "projects",
        expectedReadinessGain: 1.4,
        estimatedMinutes: 90,
        whyItMatters: "Essential for backend roles.",
      );
      
      final systemContext = {
        "user": userProfile.toJson(),
        "skills": skillProgress.map((s) => s.toJson()).toList(),
        "currentBottleneck": currentBottleneck.toJson(),
      };

      // 4. Call the deployed Supabase Edge Function passing the full array AND context graph
      final supabase = ref.read(supabaseClientProvider);
      final response = await supabase.functions.invoke(
        'ai_coach',
        body: {
          'contents': contents,
          'context': systemContext,
        },
      );

      // 4. Parse the reply and save to Isar and state
      final data = response.data;
      final aiReplyText = data['reply'] ?? "Sorry, I received an empty response.";

      final aiMessage = ChatMessage()
        ..text = aiReplyText
        ..isUser = false
        ..timestamp = DateTime.now();

      await DatabaseService.saveMessage(aiMessage);
      state = AsyncValue.data([...state.value ?? [], aiMessage]);
    } on FunctionException catch (e) {
      final errorMessage = ChatMessage()
        ..text = "System Error: Failed to connect to the AI service. (${e.details ?? 'Unknown error'})"
        ..isUser = false
        ..timestamp = DateTime.now();
      await DatabaseService.saveMessage(errorMessage);
      state = AsyncValue.data([...state.value ?? [], errorMessage]);
    } catch (e) {
      final errorMessage = ChatMessage()
        ..text = "Network Error: Could not reach the Career AI. Please check your connection."
        ..isUser = false
        ..timestamp = DateTime.now();
      await DatabaseService.saveMessage(errorMessage);
      state = AsyncValue.data([...state.value ?? [], errorMessage]);
    } finally {
      _isLoading = false;
    }
  }
}
