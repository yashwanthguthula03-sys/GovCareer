import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'core/constants/env_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'core/routing/app_router.dart';
import 'core/services/offline_sync_service.dart';
import 'core/services/analytics_service.dart';
import 'services/database_service.dart';
import 'services/push_notification_service.dart';
import 'features/career_intelligence/data/repositories/mock_career_repository.dart';
import 'features/error_handling/presentation/screens/critical_error_screen.dart';
import 'firebase_options.dart';
import 'providers/user_tracking_provider.dart' show snackBarKey;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  String? initializationError;
  try {
    // 1. Load environment variables first — everything depends on them
    await dotenv.load(fileName: '.env');

    // 2. Firebase (FCM requires this before push notification service)
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    ).timeout(const Duration(seconds: 5));

    // 3. Supabase
    await Supabase.initialize(
      url: EnvConstants.supabaseUrl,
      anonKey: EnvConstants.supabaseAnonKey,
    ).timeout(const Duration(seconds: 5));

    // 4. Local database (Isar)
    await DatabaseService.init().timeout(const Duration(seconds: 5));
    await MockCareerRepository.seedDatabase();

    // 5. Push notifications (tier-aware)
    await PushNotificationService.init(
      messengerKey: snackBarKey,
    ).timeout(const Duration(seconds: 5));

    // 6. Observability + Analytics — non-blocking
    unawaited(AnalyticsService.init(
      posthogApiKey: dotenv.env['POSTHOG_API_KEY'] ?? '',
      sentryDsn: dotenv.env['SENTRY_DSN'] ?? '',
      debugMode: false,
    ));

    // 7. Offline sync (fully non-blocking)
    OfflineSyncService().initialize();

  } catch (e, stackTrace) {
    debugPrint('CRITICAL INITIALIZATION ERROR: $e');
    debugPrint('StackTrace: $stackTrace');
    initializationError = e.toString();
    // Report to Sentry even if full init failed
    Sentry.captureException(e, stackTrace: stackTrace);
  }

  runApp(
    ProviderScope(
      child: CareerFitnessApp(initializationError: initializationError),
    ),
  );
}

/// Fire-and-forget helper — avoids lint warning on unawaited futures.
void unawaited(Future<void> future) => future.catchError(
      (e) => debugPrint('Unawaited future error: $e'),
    );

class CareerFitnessApp extends ConsumerWidget {
  final String? initializationError;

  const CareerFitnessApp({super.key, this.initializationError});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // If a critical root-level error occurred (e.g. Isar schema mismatch, 
    // network timeout during Supabase init), short-circuit the router 
    // and render the recovery screen instantly.
    if (initializationError != null) {
      return CriticalErrorScreen(errorMessage: initializationError!);
    }

    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Career Fitness',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      routerConfig: AppRouter.router,
      restorationScopeId: 'career_os_app',
      // Wire the global SnackBar key so UserTrackingNotifier can surface
      // network/RLS errors without needing a BuildContext.
      scaffoldMessengerKey: snackBarKey,
    );
  }
}