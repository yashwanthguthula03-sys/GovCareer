import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/ai_memory_model.dart';
import '../models/ai_conversation_model.dart';

part 'ai_coach_repository.g.dart';

class AiCoachRepositoryException implements Exception {
  final String message;
  AiCoachRepositoryException(this.message);
  @override
  String toString() => 'AiCoachRepositoryException: $message';
}

@riverpod
AiCoachRepository aiCoachRepository(AiCoachRepositoryRef ref) {
  return AiCoachRepository(Supabase.instance.client);
}

class AiCoachRepository {
  final SupabaseClient _supabase;
  AiCoachRepository(this._supabase);

  // ─── AI Memory ──────────────────────────────────────────────────────────
  Future<List<AiMemoryModel>> getMemoryContext(String userId) async {
    try {
      final data = await _supabase.from('ai_memory').select().eq('user_id', userId);
      return data.map((json) => AiMemoryModel.fromJson(json)).toList();
    } catch (e) {
      throw AiCoachRepositoryException('Failed to fetch AI memory: $e');
    }
  }

  Future<AiMemoryModel> upsertMemory(AiMemoryModel memory) async {
    try {
      final data = await _supabase.from('ai_memory').upsert(memory.toJson()).select().single();
      return AiMemoryModel.fromJson(data);
    } catch (e) {
      throw AiCoachRepositoryException('Failed to upsert AI memory: $e');
    }
  }

  // ─── AI Conversations ───────────────────────────────────────────────────
  Future<List<AiConversationModel>> getConversationHistory(String userId) async {
    try {
      final data = await _supabase.from('ai_conversations').select().eq('user_id', userId).order('created_at', ascending: true);
      return data.map((json) => AiConversationModel.fromJson(json)).toList();
    } catch (e) {
      throw AiCoachRepositoryException('Failed to fetch conversation history: $e');
    }
  }

  Future<AiConversationModel> logMessage(AiConversationModel message) async {
    try {
      final data = await _supabase.from('ai_conversations').insert(message.toJson()).select().single();
      return AiConversationModel.fromJson(data);
    } catch (e) {
      throw AiCoachRepositoryException('Failed to log AI message: $e');
    }
  }
}
