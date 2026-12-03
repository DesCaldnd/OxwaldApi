/// Pluggable key-value secure storage interface.
///
/// Platform applications can back this with Android Keystore, Linux libsecret,
/// Windows DPAPI, or macOS Keychain (e.g. via `flutter_secure_storage`).
abstract interface class SecureStorage {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
  Future<void> deleteAll();
}

/// Pure-Dart in-memory [SecureStorage] implementation for tests and ephemeral sessions.
class InMemorySecureStorage implements SecureStorage {
  final Map<String, String> _store = <String, String>{};

  Map<String, String> get snapshot => Map<String, String>.unmodifiable(_store);

  @override
  Future<String?> read(String key) async => _store[key];

  @override
  Future<void> write(String key, String value) async {
    _store[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _store.remove(key);
  }

  @override
  Future<void> deleteAll() async {
    _store.clear();
  }
}
