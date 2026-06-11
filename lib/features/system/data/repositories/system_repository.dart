import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/notification_model.dart';
import '../models/analytics_event_model.dart';

part 'system_repository.g.dart';

class SystemRepositoryException implements Exception {
  final String message;
  SystemRepositoryException(this.message);
  @override
  String toString() => 'SystemRepositoryException: $message';
}

@riverpod
SystemRepository systemRepository(SystemRepositoryRef ref) {
  return SystemRepository(Supabase.instance.client);
}

class SystemRepository {
  final SupabaseClient _supabase;
  SystemRepository(this._supabase);

  // ─── Notifications ────────────────────────────────────────────────────────
  Future<List<NotificationModel>> getNotifications(String userId) async {
    try {
      final data = await _supabase.from('notifications').select().eq('user_id', userId).order('created_at', ascending: false);
      return data.map((json) => NotificationModel.fromJson(json)).toList();
    } catch (e) {
      throw SystemRepositoryException('Failed to fetch notifications: $e');
    }
  }

  Future<NotificationModel> markNotificationRead(String notificationId) async {
    try {
      final data = await _supabase
          .from('notifications')
          .update({'is_read': true})
          .eq('id', notificationId)
          .select()
          .single();
      return NotificationModel.fromJson(data);
    } catch (e) {
      throw SystemRepositoryException('Failed to mark notification read: $e');
    }
  }

  // ─── Analytics ──────────────────────────────────────────────────────────
  Future<AnalyticsEventModel> logEvent(AnalyticsEventModel event) async {
    try {
      final data = await _supabase.from('analytics_events').insert(event.toJson()).select().single();
      return AnalyticsEventModel.fromJson(data);
    } catch (e) {
      throw SystemRepositoryException('Failed to log analytics event: $e');
    }
  }
}
