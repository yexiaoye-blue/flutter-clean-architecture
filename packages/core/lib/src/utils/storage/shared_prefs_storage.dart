import 'dart:convert' show json;

import 'package:core/core.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Local storage by [SharedPreferences]
///
/// https://github.com/ssoad/flutter_riverpod_clean_architecture/blob/main/lib/core/storage/local_storage_service.dart
class SharedPrefsStorage {
  /// constructor
  const SharedPrefsStorage(this._prefs);

  final SharedPreferences _prefs;

  /// Save string data
  Future<bool> setString(String key, String value) async {
    try {
      return await _prefs.setString(key, value);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Get string data
  String? getString(String key) {
    try {
      return _prefs.getString(key);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Save boolean data
  Future<bool> setBool({required String key, required bool value}) async {
    try {
      return await _prefs.setBool(key, value);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Get boolean data
  bool? getBool(String key) {
    try {
      return _prefs.getBool(key);
    } catch (e) {
      throw const  CacheException();
    }
  }

  /// Save int data
  Future<bool> setInt(String key, int value) async {
    try {
      return await _prefs.setInt(key, value);
    } catch (e) {
      throw const  CacheException();
    }
  }

  /// Get int data
  int? getInt(String key) {
    try {
      return _prefs.getInt(key);
    } catch (e) {
      throw const  CacheException();
    }
  }

  /// Save double data
  Future<bool> setDouble(String key, double value) async {
    try {
      return await _prefs.setDouble(key, value);
    } catch (e) {
      throw const  CacheException();
    }
  }

  /// Get double data
  double? getDouble(String key) {
    try {
      return _prefs.getDouble(key);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Save list of strings data
  Future<bool> setStringList(String key, List<String> value) async {
    try {
      return await _prefs.setStringList(key, value);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Get list of strings data
  List<String>? getStringList(String key) {
    try {
      return _prefs.getStringList(key);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Save object data (converts to JSON string)
  Future<bool> setObject(String key, Object value) async {
    try {
      final String jsonString = json.encode(value);
      return await _prefs.setString(key, jsonString);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Get object data (converts from JSON string)
  dynamic getObject(String key) {
    try {
      final String? jsonString = _prefs.getString(key);
      if (jsonString == null) return null;
      return json.decode(jsonString);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Check if key exists
  bool hasKey(String key) {
    try {
      return _prefs.containsKey(key);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Remove data by key
  Future<bool> remove(String key) async {
    try {
      return await _prefs.remove(key);
    } catch (e) {
      throw const CacheException();
    }
  }

  /// Clear all data
  Future<bool> clear() async {
    try {
      return await _prefs.clear();
    } catch (e) {
      throw const CacheException();
    }
  }
}
