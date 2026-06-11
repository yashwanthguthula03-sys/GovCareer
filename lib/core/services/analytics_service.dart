import 'package:flutter/material.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

// ─────────────────────────────────────────────────────────────────────────────
// AnalyticsService — Layer 15 (Analytics) + Layer 16 (Observability)
//
// Single facade for all analytics and observability.
// Usage: AnalyticsService.track(AnalyticsEvent.recruitmentViewed, {...})
//        AnalyticsService.identify(userId)
//        AnalyticsService.isFeatureEnabled('recommendations_v2')
//
// Environment:
//   POSTHOG_API_KEY — from .env / app secrets
//   SENTRY_DSN      — from .env / app secrets
// ─────────────────────────────────────────────────────────────────────────────

abstract final class AnalyticsService {

  // ── Init ────────────────────────────────────────────────────────────────────

  static Future<void> init({
    required String posthogApiKey,
    required String sentryDsn,
    bool debugMode = false,
  }) async {
    // PostHog — analytics + feature flags (v4 API)
    if (posthogApiKey.isNotEmpty) {
      final config = PostHogConfig(posthogApiKey)
        ..host = 'https://app.posthog.com'
        ..debug = debugMode
        ..captureApplicationLifecycleEvents = true;
      await Posthog().setup(config);
    }

    // Sentry — crash reporting + performance
    if (sentryDsn.isNotEmpty) {
      await SentryFlutter.init(
        (options) {
          options.dsn = sentryDsn;
          options.debug = debugMode;
          options.tracesSampleRate = debugMode ? 1.0 : 0.2;
          options.environment = debugMode ? 'development' : 'production';
          options.attachScreenshot = false;
          options.attachViewHierarchy = false;
        },
      );
    }
  }

  // ── User Identity ────────────────────────────────────────────────────────────

  static Future<void> identify(String userId, {Map<String, Object>? properties}) async {
    try {
      await Posthog().identify(
        userId: userId,
        userPropertiesSetOnce: {
          'platform': 'android',
          'app_version': '1.0.0',
          ...?properties,
        },
      );
    } catch (e) {
      debugPrint('Analytics identify error: $e');
    }
  }

  static Future<void> reset() async {
    try {
      await Posthog().reset();
    } catch (e) {
      debugPrint('Analytics reset error: $e');
    }
  }

  // ── Event Tracking ───────────────────────────────────────────────────────────

  static Future<void> track(String event, [Map<String, Object>? properties]) async {
    try {
      await Posthog().capture(
        eventName: event,
        properties: properties,
      );
    } catch (e) {
      debugPrint('Analytics track error: $e');
    }
  }

  // ── Screen Tracking ──────────────────────────────────────────────────────────

  static Future<void> screen(String screenName, [Map<String, Object>? properties]) async {
    try {
      await Posthog().screen(
        screenName: screenName,
        properties: properties,
      );
    } catch (e) {
      debugPrint('Analytics screen error: $e');
    }
  }

  // ── Feature Flags ────────────────────────────────────────────────────────────

  /// Returns true if a PostHog feature flag is enabled for the current user.
  /// Use this before shipping new features:
  ///   if (await AnalyticsService.isFeatureEnabled('recommendations_v2')) { ... }
  static Future<bool> isFeatureEnabled(String flagKey) async {
    try {
      final enabled = await Posthog().isFeatureEnabled(flagKey);
      return enabled == true;
    } catch (e) {
      return false; // Fail safe: disabled
    }
  }

  /// Returns the string value of a feature flag (for A/B test variants).
  static Future<String?> getFeatureFlagVariant(String flagKey) async {
    try {
      final payload = await Posthog().getFeatureFlagPayload(flagKey);
      return payload?.toString();
    } catch (e) {
      return null;
    }
  }

  // ── Error Reporting ──────────────────────────────────────────────────────────

  static Future<void> captureError(
    dynamic exception, {
    dynamic stackTrace,
    String? hint,
    Map<String, dynamic>? extra,
  }) async {
    try {
      await Sentry.captureException(
        exception,
        stackTrace: stackTrace,
        hint: hint != null ? Hint.withMap({'message': hint, ...?extra}) : null,
      );
    } catch (e) {
      debugPrint('Sentry error capture failed: $e');
    }
  }

  // ── Performance Transactions ─────────────────────────────────────────────────

  /// Wraps an async operation and records its duration to Sentry + PostHog.
  /// Example:
  ///   final jobs = await AnalyticsService.measure(
  ///     'eligibility_computation',
  ///     () => repository.getPersonalizedFeed(profile: profile, graph: graph, trackedJobIds: {}),
  ///   );
  static Future<T> measure<T>(
    String operationName,
    Future<T> Function() operation, {
    String? sector,
    Map<String, dynamic>? tags,
  }) async {
    final stopwatch = Stopwatch()..start();
    ISentrySpan? span;

    try {
      final txn = Sentry.getSpan();
      span = txn?.startChild(operationName, description: sector);

      final result = await operation();

      span?.status = const SpanStatus.ok();
      stopwatch.stop();

      // Track latency in PostHog
      await track('performance_measured', {
        'operation': operationName,
        'duration_ms': stopwatch.elapsedMilliseconds,
        if (sector != null) 'sector': sector,
        ...?tags,
      });

      return result;
    } catch (e, st) {
      span?.status = const SpanStatus.internalError();
      await captureError(e, stackTrace: st, hint: 'measure($operationName)');
      rethrow;
    } finally {
      await span?.finish();
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AnalyticsEvent — Canonical event names
// Using constants prevents typos across the codebase.
// ─────────────────────────────────────────────────────────────────────────────
abstract final class AnalyticsEvent {
  // Onboarding
  static const String onboardingStarted    = 'onboarding_started';
  static const String profileCompleted     = 'profile_completed';
  static const String sectorSelected       = 'sector_selected';
  static const String consentGranted       = 'consent_granted';
  static const String consentDenied        = 'consent_denied';

  // Recruitment Exploration
  static const String feedViewed           = 'feed_viewed';
  static const String recruitmentViewed    = 'recruitment_viewed';
  static const String graphViewed          = 'recruitment_graph_viewed'; // Knowledge Graph panel
  static const String historyViewed        = 'recruitment_history_viewed';
  static const String pdfOpened            = 'notification_pdf_opened';
  static const String searchPerformed      = 'search_performed';

  // Personal Career State
  static const String trackingStarted      = 'tracking_started';
  static const String trackingStopped      = 'tracking_stopped';
  static const String applicationStarted   = 'application_started';
  static const String examTaken            = 'exam_taken';
  static const String resultChecked        = 'result_checked';

  // Eligibility Engine
  static const String eligibilityChecked   = 'eligibility_checked';
  static const String matchScoreComputed   = 'match_score_computed';

  // Notifications
  static const String notificationTapped   = 'notification_tapped';
  static const String notificationDismissed = 'notification_dismissed';

  // Data Vault
  static const String dataExported        = 'data_exported';
  static const String dataDeleted         = 'data_deleted';
  static const String accountDeletedRequested = 'account_deletion_requested';

  // Offline
  static const String offlineMode          = 'offline_mode_entered';
  static const String syncCompleted        = 'sync_completed';
}
