import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/income_stream_repository.dart';
import '../../domain/entities/income_stream_entity.dart';

part 'income_stream_notifier.g.dart';

@riverpod
class IncomeStreamNotifier extends _$IncomeStreamNotifier {
  @override
  FutureOr<List<IncomeStreamEntity>> build() async {
    final repository = IncomeStreamRepository();
    
    // Fetch models from Java Backend
    final models = await repository.fetchIncomeStreams();
    
    // Convert Models to Entities for the UI
    return models.map((model) => model.toEntity()).toList();
  }

  // Fixes the "method 'toggleStream' isn't defined" error
  void toggleStream(String id) {
    final currentStreams = state.valueOrNull;
    if (currentStreams != null) {
      state = AsyncData(
        currentStreams.map((stream) {
          if (stream.id == id) {
            // Assuming your Entity has a copyWith method. 
            // If not, just create a new instance of the Entity here!
            return stream.copyWith(isActive: !stream.isActive);
          }
          return stream;
        }).toList(),
      );
    }
  }
}