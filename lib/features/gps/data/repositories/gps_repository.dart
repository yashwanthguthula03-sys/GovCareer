import 'package:flutter_riverpod/flutter_riverpod.dart';

final gpsRepositoryProvider = Provider<GPSRepository>((ref) {
  return GPSRepository();
});

class GPSRepository {
  /// Calculates a mock probability of success based on the number of completed missions.
  double calculateSuccessProbability(int completedMissions) {
    if (completedMissions == 0) return 0.05; // 5%
    if (completedMissions == 1) return 0.15; // 15%
    if (completedMissions == 2) return 0.28; // 28%
    if (completedMissions == 3) return 0.42; // 42%
    
    // 4+ missions
    double probability = 0.70 + (completedMissions * 0.02);
    return probability > 0.99 ? 0.99 : probability; // Cap at 99%
  }
}
