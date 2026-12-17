import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:wa_crm_mobile/core/storage/local_storage_keys.dart';

class TokenStorage {
  final FlutterSecureStorage _storage;
  final Map<String, String> _memoryFallback = <String, String>{};

  TokenStorage([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  Future<void> _safeWrite(String key, String value) async {
    _memoryFallback[key] = value;
    try {
      await _storage.write(key: key, value: value);
    } catch (_) {
      // Fallback to in-memory map if WebCrypto/secure storage fails.
    }
  }

  Future<String?> _safeRead(String key) async {
    try {
      final value = await _storage.read(key: key);
      if (value != null) return value;
    } catch (_) {
      // Fallback to in-memory map if WebCrypto/secure storage fails.
    }
    return _memoryFallback[key];
  }

  Future<void> _safeDelete(String key) async {
    _memoryFallback.remove(key);
    try {
      await _storage.delete(key: key);
    } catch (_) {
      // Ignore secure storage delete errors on fallback.
    }
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait([
      _safeWrite(LocalStorageKeys.accessToken, accessToken),
      _safeWrite(LocalStorageKeys.refreshToken, refreshToken),
    ]);
  }

  Future<String?> getAccessToken() {
    return _safeRead(LocalStorageKeys.accessToken);
  }

  Future<String?> getRefreshToken() {
    return _safeRead(LocalStorageKeys.refreshToken);
  }

  Future<void> saveLoginHints({
    required String slug,
    required String email,
  }) async {
    await Future.wait([
      _safeWrite(LocalStorageKeys.tenantSlug, slug),
      _safeWrite(LocalStorageKeys.lastEmail, email),
    ]);
  }

  Future<String?> getTenantSlug() {
    return _safeRead(LocalStorageKeys.tenantSlug);
  }

  Future<String?> getLastEmail() {
    return _safeRead(LocalStorageKeys.lastEmail);
  }

  Future<void> saveThemeMode(String mode) {
    return _safeWrite(LocalStorageKeys.theme, mode);
  }

  Future<String?> getThemeMode() {
    return _safeRead(LocalStorageKeys.theme);
  }

  Future<void> clearTokens() async {
    await Future.wait([
      _safeDelete(LocalStorageKeys.accessToken),
      _safeDelete(LocalStorageKeys.refreshToken),
    ]);
  }
}
