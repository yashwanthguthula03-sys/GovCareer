import 'package:flutter_riverpod/flutter_riverpod.dart';

enum NetworkState { online, offline }

class NetworkStatusNotifier extends StateNotifier<NetworkState> {
  NetworkStatusNotifier() : super(NetworkState.online);

  DateTime? _lastOfflineDetected;
  DateTime? get lastOfflineDetected => _lastOfflineDetected;

  void setOffline() {
    if (state != NetworkState.offline) {
      _lastOfflineDetected = DateTime.now();
      state = NetworkState.offline;
    }
  }

  void setOnline() {
    if (state != NetworkState.online) {
      state = NetworkState.online;
    }
  }
}

final networkStatusProvider = StateNotifierProvider<NetworkStatusNotifier, NetworkState>((ref) {
  return NetworkStatusNotifier();
});
