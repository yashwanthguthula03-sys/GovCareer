import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/chat_message.dart';
import '../features/career_intelligence/data/models/career_intelligence_model.dart';
import '../domain/models/job_entity.dart';
import '../domain/models/user_profile_model.dart';
import '../domain/models/career_event_model.dart';
import '../domain/models/career_graph_model.dart';

class DatabaseService {
  static late Isar _isar;
  static Isar get instance => _isar;

  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [
        ChatMessageSchema,
        CareerIntelligenceSchema,
        JobEntitySchema,
        UserProfileModelSchema,
        CareerEventModelSchema,   // Phase 2 — career event log
        CareerGraphModelSchema,   // Phase 3 — career graph engine
      ],
      directory: dir.path,
    );
  }

  static Future<void> saveMessage(ChatMessage message) async {
    await _isar.writeTxn(() async {
      await _isar.chatMessages.put(message);
    });
  }

  static Stream<UserProfileModel?> watchUserProfile(String id) {
    return _isar.userProfileModels.filter().idEqualTo(id).watch(fireImmediately: true).map((events) => events.isEmpty ? null : events.first);
  }

  static Future<List<ChatMessage>> getChatHistory() async {
    return await _isar.chatMessages.where().sortByTimestamp().findAll();
  }
}
