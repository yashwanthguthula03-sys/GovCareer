import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';
import 'package:path_provider/path_provider.dart';

class CriticalErrorScreen extends StatelessWidget {
  final String errorMessage;

  const CriticalErrorScreen({super.key, required this.errorMessage});

  Future<void> _resetAppData() async {
    HapticFeedback.heavyImpact();
    try {
      final dir = await getApplicationDocumentsDirectory();
      if (dir.existsSync()) {
        dir.deleteSync(recursive: true);
      }
      debugPrint("Local application data cleared.");
      // Restart the app forcefully (only works by exiting and asking user to relaunch)
      SystemNavigator.pop();
    } catch (e) {
      debugPrint("Failed to clear app data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.dark,
      darkTheme: AppTheme.darkTheme,
      home: Scaffold(
        backgroundColor: AppTheme.darkBg,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.warning_amber_rounded, color: AppTheme.danger, size: 64),
                const SizedBox(height: 24),
                const Text(
                  "Critical Initialization Error",
                  style: TextStyle(
                    color: AppTheme.darkTextHi,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "The application failed to initialize its core databases or network layers. This usually happens after a major schema update or severe network timeout.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.darkTextMid, fontSize: 14, height: 1.5),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.darkBorder),
                    ),
                    child: SingleChildScrollView(
                      child: Text(
                        errorMessage,
                        style: const TextStyle(color: AppTheme.danger, fontSize: 12, fontFamily: 'monospace'),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: _resetAppData,
                  icon: const Icon(Icons.delete_forever),
                  label: const Text("Reset App Data & Exit"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.danger,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
