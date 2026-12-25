import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Penyimpanan token Bearer (Personal Access Token, PLAN-01 §7).
abstract interface class TokenStorage {
  Future<String?> read();
  Future<void> write(String token);
  Future<void> clear();
}

/// Token disimpan terenkripsi (Android Keystore) lewat flutter_secure_storage,
/// dengan cache di memori agar tidak membaca storage tiap request.
class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage({FlutterSecureStorage? storage, this.key = defaultKey})
      // Bawaan v11: AES-GCM dengan kunci terbungkus Android Keystore.
      : _storage = storage ?? const FlutterSecureStorage();

  static const defaultKey = 'kl_access_token';

  final FlutterSecureStorage _storage;
  final String key;
  String? _cache;
  bool _loaded = false;

  @override
  Future<String?> read() async {
    if (_loaded) return _cache;
    _cache = await _storage.read(key: key);
    _loaded = true;
    return _cache;
  }

  @override
  Future<void> write(String token) async {
    await _storage.write(key: key, value: token);
    _cache = token;
    _loaded = true;
  }

  @override
  Future<void> clear() async {
    await _storage.delete(key: key);
    _cache = null;
    _loaded = true;
  }
}

/// Untuk test dan pratinjau.
class MemoryTokenStorage implements TokenStorage {
  MemoryTokenStorage([this._token]);

  String? _token;

  @override
  Future<String?> read() async => _token;

  @override
  Future<void> write(String token) async => _token = token;

  @override
  Future<void> clear() async => _token = null;
}
