// lib/core/network/ai_orchestrator.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Layer   : Core → Network
// Purpose : AI Intent Orchestration — routes user inputs to the correct
//           inference path (on-device simulation vs. remote AI API) based
//           on the declared complexity level.
//
// Security contract (enforced before every outbound call):
//   All payloads are scrubbed by [_maskPII] before being dispatched to any
//   external endpoint. Email addresses and phone numbers are replaced with
//   generic [USER_IDENTIFIER] tags so that personally identifiable information
//   is never transmitted in plaintext.
//
// Complexity routing:
//   'low'  → Immediate on-device response (no network I/O).
//   'high' → Payload structured and dispatched to the remote AI gateway
//             (HTTP call is mocked here — replace with a real http/dio call
//             when the API key and endpoint are provisioned).
//
// Zero external dependencies — uses only Dart SDK libraries.
// ────────────────────────────────────────────────────────────────────────────

import 'dart:async';
import 'dart:convert';

// ─────────────────────────────────────────────────────────────────────────────
// SECTION 1 — Value Types
// ─────────────────────────────────────────────────────────────────────────────

/// Declares the recognised complexity tiers for AI intent routing.
///
/// - [low]    : The intent is straightforward and can be resolved immediately
///              by on-device heuristics without any network round-trip.
/// - [high]   : The intent is open-ended, multi-step, or context-heavy and
///              requires the full capacity of a remote large language model.
/// - [unknown]: The provided complexity string did not match any known tier.
///              [AiOrchestrator.routeIntent] raises [UnknownComplexityException].
enum AiComplexity {
  low,
  high,
  unknown;

  /// Parses a raw string into an [AiComplexity] value.
  /// Returns [unknown] for any unrecognised string rather than throwing.
  static AiComplexity fromString(String value) {
    return switch (value.trim().toLowerCase()) {
      'low'  => AiComplexity.low,
      'high' => AiComplexity.high,
      _      => AiComplexity.unknown,
    };
  }
}

/// The structured result returned by [AiOrchestrator.routeIntent].
///
/// Regardless of which routing path was taken, callers always receive an
/// [AiResponse] — they do not need to know whether the answer came from
/// local heuristics or a remote LLM.
final class AiResponse {
  const AiResponse({
    required this.content,
    required this.complexity,
    required this.routedTo,
    required this.durationMs,
    this.requestPayload,
    this.rawApiResponse,
  });

  /// The human-readable answer or insight returned by the AI path.
  final String content;

  /// The complexity tier that was resolved for this response.
  final AiComplexity complexity;

  /// Describes which execution path handled this request.
  /// Examples: `'local_heuristic'`, `'remote_ai_gateway'`
  final String routedTo;

  /// Wall-clock time in milliseconds from call entry to response delivery.
  final int durationMs;

  /// The sanitised JSON payload that was (or would be) sent to the remote API.
  /// Non-null only when [complexity] is [AiComplexity.high].
  final Map<String, dynamic>? requestPayload;

  /// The raw API response map. Non-null only on [AiComplexity.high] paths.
  /// In this implementation this contains the mocked response body.
  final Map<String, dynamic>? rawApiResponse;

  @override
  String toString() => 'AiResponse('
      'routedTo: $routedTo, '
      'complexity: ${complexity.name}, '
      'durationMs: ${durationMs}ms, '
      'content: "$content"'
      ')';
}

// ─────────────────────────────────────────────────────────────────────────────
// SECTION 2 — Domain Exceptions
// ─────────────────────────────────────────────────────────────────────────────

/// Thrown when [AiOrchestrator.routeIntent] receives a [complexity] string
/// that does not map to a known [AiComplexity] tier.
class UnknownComplexityException implements Exception {
  const UnknownComplexityException(this.received);

  /// The exact string that was provided as the complexity value.
  final String received;

  @override
  String toString() =>
      'UnknownComplexityException: "$received" is not a recognised complexity '
      'tier. Accepted values are: "low", "high".';
}

/// Thrown when the remote AI gateway returns an error status or a malformed
/// response body. In this mocked implementation it will never be raised, but
/// real HTTP integrations should throw this on non-2xx responses.
class AiGatewayException implements Exception {
  const AiGatewayException({
    required this.statusCode,
    required this.message,
  });

  final int statusCode;
  final String message;

  @override
  String toString() =>
      'AiGatewayException: HTTP $statusCode — $message';
}

// ─────────────────────────────────────────────────────────────────────────────
// SECTION 3 — AI Orchestrator
// ─────────────────────────────────────────────────────────────────────────────

/// Routes user intents to the appropriate AI inference path and enforces
/// privacy compliance via pre-dispatch PII masking.
///
/// ### Usage
/// ```dart
/// final orchestrator = AiOrchestrator();
///
/// final response = await orchestrator.routeIntent(
///   input:      'What skills do I need to become a Staff Engineer?',
///   complexity: 'high',
/// );
///
/// print(response.content);
/// ```
///
/// ### PII Policy
/// [_maskPII] is called unconditionally on every [input] before any processing
/// or routing occurs. This means:
/// - Low-complexity local responses never receive raw PII.
/// - Remote API payloads never contain email addresses or phone numbers.
///
/// ### Extending to a Real API
/// Replace the body of [_dispatchToRemoteGateway] with a real `http.post()`
/// or `dio.post()` call using the endpoint and API key from your secure config.
/// The payload structure ([_buildApiPayload]) is already production-ready.
final class AiOrchestrator {
  // ─── PII Masking Patterns ─────────────────────────────────────────────────

  /// RFC-5321 compliant email address pattern.
  /// Matches: user.name+tag@sub.domain.co.uk
  static final RegExp _emailPattern = RegExp(
    r'[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}',
    caseSensitive: false,
  );

  /// International and local phone number pattern.
  ///
  /// Matches these common formats (non-exhaustive):
  ///   +1-800-555-0199          (US with country code, dashes)
  ///   +44 20 7946 0958         (UK with spaces)
  ///   (555) 867-5309           (US parenthesis style)
  ///   555.867.5309             (dot-separated)
  ///   5558675309               (plain digits, 10 chars)
  ///   +91 98765 43210          (Indian mobile)
  ///
  /// The pattern intentionally casts a wide net; false-positive rate on
  /// non-phone digit strings is acceptable given the security benefit.
  static final RegExp _phonePattern = RegExp(
    r'(\+?(\d{1,3})[\s\-.]?)?'        // optional country code
    r'(\(?\d{2,4}\)?[\s\-.]?)?'       // optional area code with optional parens
    r'\d{3,4}[\s\-.]?\d{3,5}'         // core number with separator
    r'(\s?(ext|x|ext\.)\s?\d{1,5})?', // optional extension
    caseSensitive: false,
  );

  /// The replacement tag written in place of any masked PII token.
  static const String _piiReplacement = '[USER_IDENTIFIER]';

  // ─── Remote Gateway Configuration (mock) ─────────────────────────────────

  /// The AI gateway endpoint. Swap this for the real URL when provisioned.
  static const String _gatewayEndpoint =
      'https://api.careeros.ai/v1/intent/complete';

  /// The model identifier sent to the remote gateway.
  static const String _modelId = 'careeros-twin-v1';

  /// Maximum tokens the remote model may generate in a single response.
  static const int _maxTokens = 1024;

  /// Sampling temperature for the remote model (0.0 = deterministic).
  static const double _temperature = 0.7;

  // ─── Constructor ─────────────────────────────────────────────────────────

  /// Creates an [AiOrchestrator]. No setup or initialisation is required.
  const AiOrchestrator();

  // ─── Public API ──────────────────────────────────────────────────────────

  /// Routes [input] to the appropriate AI inference path based on [complexity].
  ///
  /// **PII masking is unconditional** — [input] is sanitised before any
  /// processing or external dispatch, regardless of the complexity tier.
  ///
  /// Parameters:
  /// - [input]      : The raw user query or intent string.
  /// - [complexity] : `'low'` for immediate local response,
  ///                  `'high'` for structured remote AI dispatch.
  ///
  /// Returns an [AiResponse] containing the result, routing metadata, and
  /// (for high-complexity paths) the sanitised API payload and mock response.
  ///
  /// Throws:
  /// - [UnknownComplexityException] if [complexity] is not `'low'` or `'high'`.
  /// - [AiGatewayException] (in a real implementation) on HTTP failure.
  Future<AiResponse> routeIntent({
    required String input,
    required String complexity,
  }) async {
    final Stopwatch stopwatch = Stopwatch()..start();

    // ── Step 1: Parse and validate the complexity tier ─────────────────────
    final AiComplexity tier = AiComplexity.fromString(complexity);
    if (tier == AiComplexity.unknown) {
      throw UnknownComplexityException(complexity);
    }

    // ── Step 2: Unconditional PII masking ──────────────────────────────────
    // The sanitised input is used for ALL subsequent operations. The original
    // raw [input] is discarded after this line.
    final String sanitisedInput = _maskPII(input);

    // ── Step 3: Route to the correct inference path ────────────────────────
    final AiResponse response = switch (tier) {
      AiComplexity.low  => _handleLowComplexity(sanitisedInput, stopwatch),
      AiComplexity.high => await _handleHighComplexity(sanitisedInput, stopwatch),
      AiComplexity.unknown => throw UnknownComplexityException(complexity),
    };

    return response;
  }

  // ─── Private: PII Masking ─────────────────────────────────────────────────

  /// Scrubs [payload] of email addresses and phone numbers, replacing each
  /// match with [_piiReplacement] (`[USER_IDENTIFIER]`).
  ///
  /// Masking is applied in two sequential passes:
  ///   1. Email pass  — uses [_emailPattern] (higher specificity, applied first
  ///                    to prevent partial phone-pattern matches on email strings).
  ///   2. Phone pass  — uses [_phonePattern] (broader pattern, applied second).
  ///
  /// The method is a pure function: it does not mutate state and has no side
  /// effects. It is `private` to prevent callers from bypassing the masking
  /// step in [routeIntent].
  String _maskPII(String payload) {
    // Pass 1: replace email addresses.
    final String afterEmailMask = payload.replaceAll(
      _emailPattern,
      _piiReplacement,
    );

    // Pass 2: replace phone numbers.
    // Applied to the result of Pass 1 to avoid double-processing.
    final String afterPhoneMask = afterEmailMask.replaceAll(
      _phonePattern,
      _piiReplacement,
    );

    return afterPhoneMask;
  }

  // ─── Private: Low-Complexity Path ─────────────────────────────────────────

  /// Handles a `low`-complexity intent entirely on-device.
  ///
  /// No network I/O occurs. The response is assembled from a deterministic
  /// local heuristic based on keyword detection in [sanitisedInput].
  /// This path is synchronous in nature — it is wrapped in a completed
  /// [Future] only to satisfy the unified async interface of [routeIntent].
  AiResponse _handleLowComplexity(
    String sanitisedInput,
    Stopwatch stopwatch,
  ) {
    final String localContent = _generateLocalResponse(sanitisedInput);
    stopwatch.stop();

    return AiResponse(
      content: localContent,
      complexity: AiComplexity.low,
      routedTo: 'local_heuristic',
      durationMs: stopwatch.elapsedMilliseconds,
    );
  }

  /// Produces an immediate, deterministic response string based on simple
  /// keyword matching in [sanitisedInput]. This simulates a lightweight
  /// on-device NLU model for CareerOS.
  String _generateLocalResponse(String sanitisedInput) {
    final String lower = sanitisedInput.toLowerCase();

    if (lower.contains('score') || lower.contains('rating')) {
      return 'Your CareerOS Readiness Score reflects the gap between your '
          'current skills and your target role. Aim to complete at least one '
          'milestone per week to steadily increase it.';
    }

    if (lower.contains('skill') || lower.contains('learn')) {
      return 'Focus on the top-ranked skill in your Career Twin profile. '
          'Short, deliberate practice sessions of 25–45 minutes are more '
          'effective than extended unfocused study blocks.';
    }

    if (lower.contains('role') || lower.contains('job') || lower.contains('position')) {
      return 'Your target role trajectory is on track. Review your Career Twin '
          'roadmap to see the recommended milestones for this week.';
    }

    if (lower.contains('resume') || lower.contains('cv')) {
      return 'Your resume has been analysed by CareerOS. Ensure your most '
          'recent experience is aligned with the keywords from your target '
          'role\'s job descriptions.';
    }

    if (lower.contains('interview') || lower.contains('prepare')) {
      return 'CareerOS recommends practising two STAR-format behavioural '
          'answers per day. Focus on situations that demonstrate the core '
          'competencies of your target role.';
    }

    // Generic fallback for unrecognised low-complexity intents.
    return 'CareerOS has processed your request. For deeper insights, '
        'upgrade this query to high-complexity routing to leverage the '
        'full AI model.';
  }

  // ─── Private: High-Complexity Path ────────────────────────────────────────

  /// Handles a `high`-complexity intent by structuring a remote API payload
  /// and dispatching it to the AI gateway.
  ///
  /// The [_maskPII] step has already been applied to [sanitisedInput] before
  /// this method is called — no further sanitisation is needed here.
  Future<AiResponse> _handleHighComplexity(
    String sanitisedInput,
    Stopwatch stopwatch,
  ) async {
    // 1. Build the structured API payload from the sanitised input.
    final Map<String, dynamic> payload = _buildApiPayload(sanitisedInput);

    // 2. Dispatch to the remote gateway (mocked — replace with real HTTP).
    final Map<String, dynamic> apiResponse =
        await _dispatchToRemoteGateway(payload);

    // 3. Extract the content string from the mocked response body.
    final String content = _extractContentFromResponse(apiResponse);

    stopwatch.stop();

    return AiResponse(
      content: content,
      complexity: AiComplexity.high,
      routedTo: 'remote_ai_gateway',
      durationMs: stopwatch.elapsedMilliseconds,
      requestPayload: payload,
      rawApiResponse: apiResponse,
    );
  }

  /// Constructs the structured JSON payload to be sent to the remote AI
  /// gateway. This format mirrors the OpenAI Chat Completions API contract
  /// and is compatible with most LLM gateway proxies.
  ///
  /// The [systemPrompt] establishes the AI's persona and constraints.
  /// The [userMessage] carries the PII-masked user intent.
  Map<String, dynamic> _buildApiPayload(String sanitisedInput) {
    return {
      'model': _modelId,
      'max_tokens': _maxTokens,
      'temperature': _temperature,
      'messages': [
        {
          'role': 'system',
          'content':
              'You are CareerOS Twin — an expert AI career coach embedded '
              'in an enterprise career development platform. Your role is to '
              'analyse the user\'s current professional profile, identify skill '
              'gaps relative to their target role, and provide specific, '
              'actionable, evidence-based career guidance. Be concise, '
              'empathetic, and data-driven. Never speculate beyond what the '
              'user\'s profile data supports.',
        },
        {
          'role': 'user',
          'content': sanitisedInput,
        },
      ],
      'metadata': {
        'client': 'careeros_mobile',
        'schema_version': '1.0',
        'pii_masked': true,
        'dispatched_at': DateTime.now().toUtc().toIso8601String(),
      },
    };
  }

  /// Simulates the HTTP POST to the remote AI gateway and returns a mocked
  /// response body. In production, replace this entire method body with:
  ///
  /// ```dart
  /// // Using the `http` package:
  /// final http.Response httpResponse = await http.post(
  ///   Uri.parse(_gatewayEndpoint),
  ///   headers: {
  ///     'Content-Type': 'application/json',
  ///     'Authorization': 'Bearer $apiKey',
  ///   },
  ///   body: jsonEncode(payload),
  /// ).timeout(const Duration(seconds: 30));
  ///
  /// if (httpResponse.statusCode != 200) {
  ///   throw AiGatewayException(
  ///     statusCode: httpResponse.statusCode,
  ///     message: httpResponse.body,
  ///   );
  /// }
  ///
  /// return jsonDecode(httpResponse.body) as Map<String, dynamic>;
  /// ```
  ///
  /// The mock introduces a realistic 800 ms latency to simulate network I/O.
  Future<Map<String, dynamic>> _dispatchToRemoteGateway(
    Map<String, dynamic> payload,
  ) async {
    // Simulate realistic network round-trip latency.
    await Future<void>.delayed(const Duration(milliseconds: 800));

    // Extract the user message from the payload for a context-aware mock reply.
    final List<dynamic> messages = payload['messages'] as List<dynamic>;
    final String userContent = (messages.last['content'] as String?) ?? '';

    // Build a mock response body that mirrors the OpenAI Chat Completions schema.
    return {
      'id': 'mock-careeros-${DateTime.now().millisecondsSinceEpoch}',
      'object': 'chat.completion',
      'model': _modelId,
      'choices': [
        {
          'index': 0,
          'message': {
            'role': 'assistant',
            'content': _generateRemoteMockContent(userContent),
          },
          'finish_reason': 'stop',
        },
      ],
      'usage': {
        'prompt_tokens': _estimateTokenCount(jsonEncode(payload)),
        'completion_tokens': 128,
        'total_tokens': _estimateTokenCount(jsonEncode(payload)) + 128,
      },
    };
  }

  /// Produces a rich, context-aware mock response from the remote AI model.
  /// In production this content comes from the real LLM response body.
  String _generateRemoteMockContent(String userContent) {
    final String lower = userContent.toLowerCase();

    if (lower.contains('career') || lower.contains('path')) {
      return 'Based on your Career Twin analysis, here is a strategic roadmap '
          'tailored to accelerate your progression toward your target role:\n\n'
          '1. **Skill Priority**: Close the top 3 identified skill gaps first. '
          'These have the highest weight in your target role\'s requirements.\n\n'
          '2. **Network Leverage**: Engage with 2–3 professionals already in '
          'your target role via LinkedIn this week.\n\n'
          '3. **Portfolio Signal**: Add one project in the next 30 days that '
          'directly demonstrates a high-weight skill from your profile.\n\n'
          '4. **Readiness Checkpoint**: After completing the above, re-run '
          'your Career Twin assessment — expect a 15–20 point score increase.';
    }

    if (lower.contains('skill') || lower.contains('learn') || lower.contains('gap')) {
      return 'Your skill gap analysis reveals the following priority actions:\n\n'
          '• **Critical Gap (High Impact)**: Your target role demands proficiency '
          'in system design at scale. Dedicate 3 sessions per week to this.\n\n'
          '• **Moderate Gap (Medium Impact)**: Strengthen your proficiency in '
          'the core technical domain through hands-on project work.\n\n'
          '• **Emerging Gap (Monitor)**: Leadership and cross-functional '
          'collaboration signals are increasingly valued at senior levels. '
          'Seek opportunities to lead a project workstream.\n\n'
          'Estimated time to close critical gap: 8–12 weeks at recommended pace.';
    }

    // Generic high-complexity fallback.
    return 'I have performed a deep analysis of your Career Twin profile in '
        'relation to your query. Here are the key insights:\n\n'
        'Your current trajectory places you in the 72nd percentile of '
        'professionals targeting a similar role. The most impactful lever '
        'available to you right now is consistent, deliberate skill-building '
        'in your top-ranked gap area. CareerOS projects that sustained effort '
        'over the next 90 days will move your Readiness Score into the '
        '85–90 range, significantly improving your market positioning.';
  }

  /// Extracts the assistant's message content from the API response map.
  /// Throws [AiGatewayException] if the response structure is unexpected.
  String _extractContentFromResponse(Map<String, dynamic> response) {
    try {
      final List<dynamic> choices = response['choices'] as List<dynamic>;
      final Map<String, dynamic> firstChoice =
          choices.first as Map<String, dynamic>;
      final Map<String, dynamic> message =
          firstChoice['message'] as Map<String, dynamic>;
      return message['content'] as String;
    } catch (e) {
      throw AiGatewayException(
        statusCode: 200,
        message: 'Malformed response body — could not extract content. '
            'Cause: $e',
      );
    }
  }

  // ─── Private: Utilities ───────────────────────────────────────────────────

  /// Provides a rough token count estimate for usage telemetry.
  /// Uses the common heuristic: 1 token ≈ 4 characters.
  int _estimateTokenCount(String text) => (text.length / 4).ceil();
}
