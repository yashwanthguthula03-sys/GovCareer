import 'package:isar/isar.dart';

part 'chat_message_model.g.dart';

enum SyncStatus {
  synced,
  pending,
  failed,
}

@collection
class ChatMessageModel {
  Id id = Isar.autoIncrement;

  final String text;
  final String sender; // 'user' or 'agent'
  final DateTime timestamp;
  
  @enumerated
  final SyncStatus syncStatus;

  ChatMessageModel({
    required this.text,
    required this.sender,
    required this.timestamp,
    this.syncStatus = SyncStatus.synced,
  });

  ChatMessageModel copyWith({
    Id? id,
    String? text,
    String? sender,
    DateTime? timestamp,
    SyncStatus? syncStatus,
  }) {
    return ChatMessageModel(
      text: text ?? this.text,
      sender: sender ?? this.sender,
      timestamp: timestamp ?? this.timestamp,
      syncStatus: syncStatus ?? this.syncStatus,
    )..id = id ?? this.id;
  }
}
