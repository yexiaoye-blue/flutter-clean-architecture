import 'package:core/core.dart';

/// Manage the user authorization
abstract class TokenManager {
  /// Update authority.
  Future<bool> updateToken(String token);

  /// Remove token
  Future<bool> removeToken();

  /// Get token
  String? getToken();

  /// Get Bearer Token
  ///
  /// Example : Bearer xxxxx
  String? get bearerToken {
    final token = getToken();
    if (token == null || token.isEmpty) return null;
    return 'Bearer $token';
  }
}

/// Implementation of [TokenManager] that handles authentication data locally.
///
/// This manger is responsible for persisting and retrieving sensitive
/// authentication information, such as the user's access token,
/// using [SharedPrefsStorage]
class TokenLocalManagerImpl extends TokenManager {
  /// Creates an [TokenLocalManagerImpl] instance
  ///
  /// Requires a [SharedPrefsStorage] to manage persistent key-value pairs.
  TokenLocalManagerImpl(this._prefsStorage);

  final SharedPrefsStorage _prefsStorage;

  /// The key used to store the authentication token in local storage.
  static const String _tokenKey = '__TOKEN__';

  @override
  String? getToken() {
    try {
      return _prefsStorage.getString(_tokenKey);
    } catch (e, stackTrace) {
      logger.d('getToken', error: e, stackTrace: stackTrace);
      throw const CacheException();
    }
  }

  @override
  Future<bool> updateToken(String token) {
    // TODO(tz): add exception
    if (token.isEmpty) throw const UnknownException();
    try {
      return _prefsStorage.setString(_tokenKey, token);
    } catch (e, stackTrace) {
      logger.d('updateToken', error: e, stackTrace: stackTrace);
      throw const CacheException();
    }
  }

  @override
  Future<bool> removeToken() {
    try {
      return _prefsStorage.remove(_tokenKey);
    } catch (e, stackTrace) {
      logger.d('removeToken', error: e, stackTrace: stackTrace);
      throw const CacheException();
    }
  }
}
