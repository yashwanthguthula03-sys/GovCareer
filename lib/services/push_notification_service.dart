import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/routing/app_router.dart';

// ─────────────────────────────────────────────────────────────────────────────
// PushNotificationService — 3-Tier Notification Handler
//
// Tier 1 — CRITICAL: Routed immediately regardless of app state.
//   deadline_tomorrow, admit_card, result, exam_date_changed
//
// Tier 2 — IMPORTANT: Standard notification tap routing.
//   new sector jobs, tracking updates
//
// Tier 3 — DISCOVERY: Silent badge update only. No interruption.
//   recommendations, trending
// ─────────────────────────────────────────────────────────────────────────────
class PushNotificationService {
  static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  // Global SnackBar key for surfacing Tier 1 alerts in-app
  static GlobalKey<ScaffoldMessengerState>? _messengerKey;

  static Future<void> init({
    GlobalKey<ScaffoldMessengerState>? messengerKey,
  }) async {
    _messengerKey = messengerKey;

    // 1. Request Permissions
    final settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('✅ FCM permission granted');
    } else {
      debugPrint('⚠️ FCM permission not granted: ${settings.authorizationStatus}');
    }

    // 2. Terminated State (app was fully closed)
    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) _handleRouting(message, fromBackground: true);
    });

    // 3. Background State (user tapped notification)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleRouting(message, fromBackground: true);
    });

    // 4. Foreground State — dispatch by tier
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _handleForeground(message);
    });
  }

  // ── Foreground handler — tier-aware ────────────────────────────────────────
  static void _handleForeground(RemoteMessage message) {
    final tier = int.tryParse(message.data['tier'] ?? '2') ?? 2;
    final title = message.notification?.title ?? '';
    final body = message.notification?.body ?? '';

    switch (tier) {
      case 1:
        // Tier 1 — CRITICAL: Show prominent SnackBar + route
        debugPrint('🔴 TIER 1 CRITICAL: $title');
        _messengerKey?.currentState?.showSnackBar(
          SnackBar(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                if (body.isNotEmpty)
                  Text(body, style: const TextStyle(fontSize: 12)),
              ],
            ),
            backgroundColor: const Color(0xFFBA1A1A),
            duration: const Duration(seconds: 8),
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'View',
              textColor: Colors.white,
              onPressed: () => _handleRouting(message),
            ),
          ),
        );
        break;

      case 2:
        // Tier 2 — IMPORTANT: Standard SnackBar
        debugPrint('🟡 TIER 2 IMPORTANT: $title');
        _messengerKey?.currentState?.showSnackBar(
          SnackBar(
            content: Text(title),
            duration: const Duration(seconds: 4),
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'View',
              textColor: Colors.white,
              onPressed: () => _handleRouting(message),
            ),
          ),
        );
        break;

      case 3:
        // Tier 3 — DISCOVERY: Silent. Update badge only, no interruption.
        debugPrint('🔵 TIER 3 DISCOVERY (silent): $title');
        break;

      default:
        debugPrint('📩 Unknown tier notification: $title');
    }
  }

  // ── Deep link routing ──────────────────────────────────────────────────────
  static void _handleRouting(RemoteMessage message, {bool fromBackground = false}) {
    final data = message.data;
    final deepLink = data['deep_link'] as String? ?? data['route'] as String?;

    if (deepLink != null && deepLink.isNotEmpty) {
      debugPrint('🔗 FCM Deep Link: $deepLink');
      AppRouter.router.push(deepLink);
      return;
    }

    // Fallback: job detail via job_id
    if (data.containsKey('job_id') || data.containsKey('recruitment_id')) {
      final id = data['job_id'] ?? data['recruitment_id'];
      AppRouter.router.push('/job_detail?id=$id');
    }
  }
}

