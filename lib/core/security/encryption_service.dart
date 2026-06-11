// lib/core/security/encryption_service.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Layer   : Core → Security
// Purpose : Application-Side Field-Level Encryption (ASFLE)
//
// Every personal data field must pass through [EncryptionService] BEFORE it
// is written to Isar or transmitted over the network. This ensures that the
// device's local database and API payloads never contain plaintext PII.
//
// Algorithm : AES-256-CBC
// Key size   : 256 bits (32 bytes) — hardware-backed via Keychain / Keystore
// IV size    : 128 bits (16 bytes) — cryptographically random, unique per call
// Encoding   : Base64(IV_bytes || Ciphertext_bytes)
//              The first 16 bytes of the decoded payload are always the IV.
//              The remaining bytes are the AES-CBC ciphertext.
//
// Dependencies (pubspec.yaml):
//   dependencies:
//     encrypt: ^5.0.3
//     flutter_secure_storage: ^9.2.2
// ────────────────────────────────────────────────────────────────────────────

import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Thrown when [EncryptionService] encounters an unrecoverable error, such as
/// a tampered payload, a corrupted key, or an incorrectly-sized ciphertext.
class EncryptionException implements Exception {
  const EncryptionException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => cause == null
      ? 'EncryptionException: $message'
      : 'EncryptionException: $message (caused by: $cause)';
}

/// Application-Side Field-Level Encryption service.
///
/// ### Lifecycle
/// Before calling [encryptField] or [decryptField], you **must** call
/// [initialize] exactly once — typically at app startup inside your Riverpod
/// bootstrap sequence.
///
/// ```dart
/// final encryptionService = EncryptionService();
/// await encryptionService.initialize();
/// ```
///
/// ### Key Management
/// The 32-byte AES key is generated once via a CSPRNG, then persisted in the
/// platform's hardware-backed secret store:
/// - **iOS / macOS** → Keychain (with `kSecAttrAccessibleAfterFirstUnlock`)
/// - **Android**     → EncryptedSharedPreferences backed by Android Keystore
///
/// On every subsequent app launch, [initialize] loads the key from secure
/// storage. The raw key bytes never leave the security boundary of this class.
///
/// ### Thread Safety
/// All public methods are `async`. Dart's single-threaded event loop ensures
/// that there are no data races, but callers must `await` each call.
class EncryptionService {
  // ─── Constants ────────────────────────────────────────────────────────────

  /// The secure-storage key under which the AES-256 key is persisted.
  static const String _storageKey = 'career_os_aes256_key_v1';

  /// AES block size = 128 bits = 16 bytes. Also the IV length for CBC mode.
  static const int _ivLengthBytes = 16;

  /// Required AES-256 key length in bytes.
  static const int _keyLengthBytes = 32;

  // ─── Dependencies ─────────────────────────────────────────────────────────

  /// Platform-native secure storage (Keychain on iOS/macOS, Keystore on Android).
  ///
  /// Options are set to the most secure available settings on each platform:
  /// - iOS: `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`
  /// - Android: `encryptedSharedPreferences: true`
  final FlutterSecureStorage _secureStorage;

  // ─── Internal State ───────────────────────────────────────────────────────

  /// The lazily-initialised AES-256 key. Null until [initialize] completes.
  enc.Key? _key;

  /// The single [enc.Encrypter] instance, reused across all calls after init.
  enc.Encrypter? _encrypter;

  /// CSPRNG used for IV generation. Dart's [Random.secure] is backed by the
  /// platform OS CSPRNG (`/dev/urandom` on POSIX, `CryptGenRandom` on Win).
  final Random _secureRandom = Random.secure();

  // ─── Constructor ──────────────────────────────────────────────────────────

  /// Creates an [EncryptionService].
  ///
  /// [secureStorage] is optional — pass a mock in tests. Production callers
  /// should use the default.
  EncryptionService({
    FlutterSecureStorage? secureStorage,
  }) : _secureStorage = secureStorage ??
            const FlutterSecureStorage(
              // iOS / macOS: Key is accessible after first unlock, this device only.
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock_this_device,
              ),
              // Android: Back the preference store with Android Keystore AES-256.
              aOptions: AndroidOptions(
                encryptedSharedPreferences: true,
              ),
            );

  // ─── Initialisation ───────────────────────────────────────────────────────

  /// Loads (or generates) the AES-256 key from the platform secure store.
  ///
  /// **Must be awaited once before any call to [encryptField] or
  /// [decryptField].** Safe to call multiple times — subsequent calls are
  /// no-ops if the service is already initialised.
  ///
  /// Throws [EncryptionException] if the stored key is corrupt (wrong size).
  Future<void> initialize() async {
    // Guard: skip re-initialisation on duplicate calls.
    if (_key != null && _encrypter != null) return;

    final Uint8List keyBytes = await _loadOrGenerateKey();
    _key = enc.Key(keyBytes);
    _encrypter = enc.Encrypter(enc.AES(_key!, mode: enc.AESMode.cbc));
  }

  // ─── Public API ───────────────────────────────────────────────────────────

  /// Encrypts [plainText] using AES-256-CBC with a freshly-generated random IV.
  ///
  /// Returns a single Base64 string in the format:
  /// ```
  /// Base64( IV[16 bytes] || Ciphertext[N bytes] )
  /// ```
  ///
  /// The IV is unique per invocation — identical plaintexts produce different
  /// ciphertexts on every call, which eliminates frequency-analysis attacks.
  ///
  /// Throws [StateError] if [initialize] has not been called.
  /// Throws [EncryptionException] on any internal encryption failure.
  String encryptField(String plainText) {
    _assertInitialised();

    try {
      // 1. Generate a cryptographically random 16-byte IV for this field only.
      final Uint8List ivBytes = _generateRandomIV();
      final enc.IV iv = enc.IV(ivBytes);

      // 2. Encrypt the plaintext under AES-256-CBC.
      final enc.Encrypted encrypted = _encrypter!.encrypt(plainText, iv: iv);

      // 3. Concatenate IV || Ciphertext into a single byte buffer.
      //    Layout: [0..15] = IV, [16..N] = ciphertext
      final Uint8List combined = Uint8List(_ivLengthBytes + encrypted.bytes.length);
      combined.setRange(0, _ivLengthBytes, ivBytes);
      combined.setRange(_ivLengthBytes, combined.length, encrypted.bytes);

      // 4. Base64-encode the combined buffer for safe string storage/transport.
      return base64Encode(combined);
    } catch (e) {
      throw EncryptionException('encryptField failed', cause: e);
    }
  }

  /// Decrypts a value previously produced by [encryptField].
  ///
  /// Expects [encryptedBase64] to be a Base64 string of at least 17 bytes
  /// when decoded (16 IV + at least 1 ciphertext byte).
  ///
  /// Returns the original plaintext string.
  ///
  /// Throws [StateError] if [initialize] has not been called.
  /// Throws [EncryptionException] if the payload is malformed or decryption fails.
  String decryptField(String encryptedBase64) {
    _assertInitialised();

    late Uint8List combined;
    try {
      combined = base64Decode(encryptedBase64);
    } catch (e) {
      throw EncryptionException(
        'decryptField: base64 decode failed — payload may be corrupted',
        cause: e,
      );
    }

    // Minimum size: 16-byte IV + at least one full AES block (16 bytes).
    if (combined.length <= _ivLengthBytes) {
      throw EncryptionException(
        'decryptField: payload too short (${combined.length} bytes). '
        'Expected > $_ivLengthBytes bytes. Payload may be tampered.',
      );
    }

    try {
      // 1. Extract the first 16 bytes as the IV.
      final Uint8List ivBytes = combined.sublist(0, _ivLengthBytes);
      final enc.IV iv = enc.IV(ivBytes);

      // 2. Extract the remainder as the ciphertext.
      final Uint8List cipherBytes = combined.sublist(_ivLengthBytes);
      final enc.Encrypted encrypted = enc.Encrypted(cipherBytes);

      // 3. Decrypt and return the plaintext.
      return _encrypter!.decrypt(encrypted, iv: iv);
    } catch (e) {
      throw EncryptionException('decryptField failed', cause: e);
    }
  }

  /// Returns `true` if [initialize] has already been called successfully.
  bool get isInitialised => _key != null && _encrypter != null;

  // ─── Private Helpers ──────────────────────────────────────────────────────

  /// Loads the AES key from secure storage, or generates and persists a new
  /// one if no key is found (i.e., first launch on this device).
  Future<Uint8List> _loadOrGenerateKey() async {
    final String? storedBase64 = await _secureStorage.read(key: _storageKey);

    if (storedBase64 != null) {
      // Key already exists — decode and validate it.
      final Uint8List keyBytes = base64Decode(storedBase64);
      if (keyBytes.length != _keyLengthBytes) {
        throw EncryptionException(
          'Stored AES key has unexpected length: ${keyBytes.length} bytes. '
          'Expected $_keyLengthBytes bytes. '
          'The key store may be corrupt — manual remediation required.',
        );
      }
      return keyBytes;
    }

    // First launch: generate a new 32-byte key via the OS CSPRNG.
    final Uint8List newKeyBytes = _generateSecureRandomBytes(_keyLengthBytes);

    // Persist to hardware-backed secure storage before returning.
    await _secureStorage.write(
      key: _storageKey,
      value: base64Encode(newKeyBytes),
    );

    return newKeyBytes;
  }

  /// Generates [length] cryptographically random bytes using [Random.secure].
  Uint8List _generateSecureRandomBytes(int length) {
    final Uint8List bytes = Uint8List(length);
    for (int i = 0; i < length; i++) {
      bytes[i] = _secureRandom.nextInt(256);
    }
    return bytes;
  }

  /// Generates a fresh 16-byte IV for a single encryption operation.
  Uint8List _generateRandomIV() => _generateSecureRandomBytes(_ivLengthBytes);

  /// Throws [StateError] if the service has not been initialised.
  void _assertInitialised() {
    if (_key == null || _encrypter == null) {
      throw StateError(
        'EncryptionService is not initialised. '
        'Await EncryptionService.initialize() before encrypting or decrypting.',
      );
    }
  }
}
