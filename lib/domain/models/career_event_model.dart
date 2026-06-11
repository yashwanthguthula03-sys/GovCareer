import 'package:isar/isar.dart';

part 'career_event_model.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// CareerEventModel — Isar-side mirror of the Supabase `career_events` table.
//
// Design: Append-only. Never update or delete records.
// Every user interaction with a recruitment is recorded here.
// Records with `synced = false` are queued for push to Supabase.
// ─────────────────────────────────────────────────────────────────────────────
@collection
class CareerEventModel {
  Id isarId = Isar.autoIncrement;

  /// Remote UUID from Supabase (null until synced)
  @Index()
  String? remoteId;

  @Index()
  late String userId;

  @Index()
  late String recruitmentId;

  /// Event type constants — use [CareerEventType] for safety.
  late String eventType;

  /// Flexible JSON payload stored as a string.
  /// e.g., '{"score": 142, "rank": 1204, "category": "OBC"}'
  late String payload;

  /// 'USER' = triggered by user action
  /// 'SYSTEM' = triggered by backend (admit card, result, etc.)
  late String source;

  late DateTime occurredAt;

  /// false = pending sync to Supabase, true = confirmed on server
  @Index()
  late bool synced;
}

// ─────────────────────────────────────────────────────────────────────────────
// Event type constants — keep in sync with Supabase CHECK constraint
// ─────────────────────────────────────────────────────────────────────────────
abstract final class CareerEventType {
  static const String tracked              = 'TRACKED';
  static const String untracked            = 'UNTRACKED';
  static const String applied              = 'APPLIED';
  static const String formSubmitted        = 'FORM_SUBMITTED';
  static const String feePaid              = 'FEE_PAID';
  static const String admitCardDownloaded  = 'ADMIT_CARD_DOWNLOADED';
  static const String examTaken            = 'EXAM_TAKEN';
  static const String resultChecked        = 'RESULT_CHECKED';
  static const String documentVerified     = 'DOCUMENT_VERIFIED';
  static const String offerReceived        = 'OFFER_RECEIVED';
  static const String joined               = 'JOINED';
}
