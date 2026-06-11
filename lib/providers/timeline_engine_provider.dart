import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/domain/models/lifecycle_event_model.dart';
import 'package:careeros_mobile/repositories/job_repository.dart';

/// The Timeline Engine processes raw lifecycle events and deterministically
/// maps them into an actionable State Machine for the UI to render.
final timelineEngineProvider = FutureProvider.family<List<TimelineNode>, String>((ref, String jobId) async {
  final repository = ref.watch(jobRepositoryProvider);
  final events = await repository.getLifecycleForJob(jobId);
  
  if (events.isEmpty) return [];

  final now = DateTime.now();
  final nodes = <TimelineNode>[];
  
  int activeIndex = -1;
  
  // Pass 1: Raw mapping based strictly on available dates
  List<EventState> rawStates = [];
  
  for (int i = 0; i < events.length; i++) {
    final event = events[i];
    EventState state = EventState.unknown;
    
    if (event.startDate != null && event.endDate != null) {
      if (event.endDate!.isBefore(now)) {
        state = EventState.completed;
      } else if (event.startDate!.isBefore(now) && event.endDate!.isAfter(now)) {
        state = EventState.active;
        activeIndex = i;
      } else if (event.startDate!.isAfter(now)) {
        state = EventState.upcoming;
      }
    } else if (event.startDate != null) {
      if (event.startDate!.isAfter(now)) {
        state = EventState.upcoming;
      } else {
        // Started but no explicit end date known
        state = EventState.active;
        activeIndex = i;
      }
    } else if (event.endDate != null) {
      if (event.endDate!.isBefore(now)) {
        state = EventState.completed;
      } else {
        // Ends in the future, assume active
        state = EventState.active;
        activeIndex = i;
      }
    }
    rawStates.add(state);
  }
  
  // Pass 2: Contextual deduction for missing dates
  bool hasActive = activeIndex != -1;
  
  // If we didn't find a strictly active stage based on dates, 
  // the first non-completed stage is inferred as the current/pending milestone.
  if (!hasActive) {
    for (int i = 0; i < events.length; i++) {
      if (rawStates[i] == EventState.unknown || rawStates[i] == EventState.upcoming) {
        activeIndex = i;
        hasActive = true;
        break;
      }
    }
  }

  // Pass 3: Final State Machine rendering assignment
  for (int i = 0; i < events.length; i++) {
    final event = events[i];
    EventState finalState = rawStates[i];
    bool isCurrent = (i == activeIndex);
    
    if (hasActive) {
      if (i < activeIndex) {
        // Force all preceding stages to completed (e.g. if exam is active, application is over)
        finalState = EventState.completed;
      } else if (i > activeIndex) {
        // Force all succeeding stages to upcoming
        finalState = EventState.upcoming;
      } else {
        // The exact current active milestone
        finalState = EventState.active;
      }
    } else {
      // Absolute edge case: every single stage is in the past
      finalState = EventState.completed;
    }
    
    nodes.add(TimelineNode(
      event: event,
      state: finalState,
      isCurrent: isCurrent,
    ));
  }
  
  return nodes;
});
