import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The Gemini API key is a credential, not a preference -- stored via
/// flutter_secure_storage (Android Keystore-backed) alongside the database
/// encryption key, never in the Hive settings box, which is not designed
/// for secrets.
class ApiKeyStore {
  const ApiKeyStore();

  static const _geminiApiKeyStorageKey = 'gemini_api_key';
  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  Future<String?> getGeminiApiKey() {
    return _secureStorage.read(key: _geminiApiKeyStorageKey);
  }

  Future<void> setGeminiApiKey(String apiKey) {
    return _secureStorage.write(key: _geminiApiKeyStorageKey, value: apiKey);
  }

  Future<void> clearGeminiApiKey() {
    return _secureStorage.delete(key: _geminiApiKeyStorageKey);
  }

  Future<bool> hasGeminiApiKey() async {
    final key = await getGeminiApiKey();
    return key != null && key.trim().isNotEmpty;
  }
}
