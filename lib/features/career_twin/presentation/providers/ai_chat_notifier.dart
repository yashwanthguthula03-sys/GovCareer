import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:careeros_mobile/features/career_twin/data/models/chat_message_model.dart';
import 'package:careeros_mobile/features/career_twin/data/providers.dart';
import 'package:careeros_mobile/features/career_twin/data/repositories/ai_chat_repository.dart';
import 'package:careeros_mobile/features/career_twin/presentation/providers/career_twin_notifier.dart';
import 'package:careeros_mobile/features/income_streams/presentation/providers/income_stream_notifier.dart';

part 'ai_chat_notifier.g.dart';

@riverpod
class AiChatNotifier extends _$AiChatNotifier {
  late final AiChatRepository _repository;
  dynamic _isar;

  @override
  Future<List<ChatMessageModel>> build() async {
    _repository = AiChatRepository();
    
    // Attempt to load Isar instance natively
    if (!kIsWeb) {
      _isar = await ref.watch(isarProvider.future);
    } else {
      _isar = null;
    }

    if (_isar != null) {
      final isarInstance = _isar as Isar;
      final history = await isarInstance.chatMessageModels.where().sortByTimestamp().findAll();
      if (history.isNotEmpty) {
        return history;
      }
    }

    // Default intro message if no history
    final defaultMsg = ChatMessageModel(
      text: 'Hello! I am CareerOS, your elite AI career agent. Ask me about your readiness score or how to reach your target role!',
      sender: 'agent',
      timestamp: DateTime.now(),
      syncStatus: SyncStatus.synced,
    );

    if (_isar != null) {
      await (_isar as Isar).writeTxn(() async {
        await (_isar as Isar).chatMessageModels.put(defaultMsg);
      });
    }

    return [defaultMsg];
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMsg = ChatMessageModel(
      text: text,
      sender: 'user',
      timestamp: DateTime.now(),
      syncStatus: SyncStatus.pending, // Optimistic pending state
    );

    // 1. Optimistic UI update
    final newList = <ChatMessageModel>[...state.valueOrNull ?? [], userMsg];
    state = AsyncData(newList);

    if (_isar != null) {
      await (_isar as Isar).writeTxn(() async {
        await (_isar as Isar).chatMessageModels.put(userMsg);
      });
    }

    try {
      // 2. Build the precise context snapshot
      final twinState = ref.read(careerTwinNotifierProvider).value;
      if (twinState == null) throw Exception('Career Twin state not initialized.');

      final incomeStreamsState = ref.read(incomeStreamNotifierProvider).value ?? [];
      final activeStreams = incomeStreamsState
          .where((stream) => stream.isActive)
          .map((stream) => stream.title)
          .toList();

      // Implement the new context compaction logic payload integration
      final eventLogMessages = state.valueOrNull ?? [];
      final eventLog = eventLogMessages.map((m) => "${m.sender.toUpperCase()}: ${m.text}").toList();

      final snapshot = {
        'currentScore': twinState.careerScore,
        'currentRole': twinState.currentRole,
        'targetRole': twinState.targetRole,
        'skills': twinState.skills,
        'activeIncomeStreams': activeStreams,
        'eventLog': eventLog, // Passed to Java Context Compactor
      };

      // 3. Post to backend proxy
      final String response = await _repository.sendMessage(text, snapshot);

      // 4. Update UI with Success
      final updatedUserMsg = userMsg.copyWith(syncStatus: SyncStatus.synced);
      final agentMsg = ChatMessageModel(
        text: response,
        sender: 'agent',
        timestamp: DateTime.now(),
        syncStatus: SyncStatus.synced,
      );

      final newList = <ChatMessageModel>[...state.valueOrNull ?? []];
      final index = newList.indexWhere((m) => m.id == userMsg.id);
      if (index != -1) newList[index] = updatedUserMsg;
      newList.add(agentMsg);
      state = AsyncData(newList);

      if (_isar != null) {
        await (_isar as Isar).writeTxn(() async {
          await (_isar as Isar).chatMessageModels.putAll([updatedUserMsg, agentMsg]);
        });
      }

      // 5. Detect state mutations using Regex
      final scoreMatch = RegExp(r'(?i)score[^0-9]*(\d{1,3})').firstMatch(response);
      if (scoreMatch != null) {
        final newScore = int.tryParse(scoreMatch.group(1) ?? '');
        if (newScore != null) {
          final int diff = newScore - twinState.careerScore;
          if (diff != 0) {
            ref.read(careerTwinNotifierProvider.notifier).applyExternalScoreDelta(diff);
          }
        }
      }

    } catch (e) {
      // Failure path: gracefully catch exceptions
      final failedUserMsg = userMsg.copyWith(syncStatus: SyncStatus.failed);
      
      final errorBubble = ChatMessageModel(
        text: 'Connection to CareerOS service interrupted. Click to retry.',
        sender: 'agent',
        timestamp: DateTime.now(),
        syncStatus: SyncStatus.failed, // Mark the bubble itself as a failed notice
      );

      final newList = <ChatMessageModel>[...state.valueOrNull ?? []];
      final index = newList.indexWhere((m) => m.id == userMsg.id);
      if (index != -1) newList[index] = failedUserMsg;
      newList.add(errorBubble);
      
      state = AsyncData(newList);

      if (_isar != null) {
        await (_isar as Isar).writeTxn(() async {
          await (_isar as Isar).chatMessageModels.put(failedUserMsg);
          // Notice we don't necessarily persist the temporary error bubble unless we want to keep it
        });
      }
    }
  }
}
