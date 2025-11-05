import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Data source for managing app preferences using SharedPreferences
@lazySingleton
class AppPreferencesDataSource {
  final SharedPreferences _preferences;

  AppPreferencesDataSource(this._preferences);

  /// Keys for stored preferences
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyLanguage = 'language';
  static const String _keyFirstLaunch = 'first_launch';
  static const String _keyPrivacyPolicyStatus = 'privacy_policy_status';

  /// Get theme mode (light/dark/system)
  String? getThemeMode() {
    return _preferences.getString(_keyThemeMode);
  }

  /// Set theme mode
  Future<bool> setThemeMode(String mode) {
    return _preferences.setString(_keyThemeMode, mode);
  }

  /// Get language code
  String? getLanguage() {
    return _preferences.getString(_keyLanguage);
  }

  /// Set language code
  Future<bool> setLanguage(String languageCode) {
    return _preferences.setString(_keyLanguage, languageCode);
  }

  /// Check if this is the first launch
  bool isFirstLaunch() {
    return _preferences.getBool(_keyFirstLaunch) ?? true;
  }

  /// Set first launch flag
  Future<bool> setFirstLaunch(bool isFirst) {
    return _preferences.setBool(_keyFirstLaunch, isFirst);
  }

  /// Clear all preferences
  Future<bool> clearAll() {
    return _preferences.clear();
  }

  /// Get a string value by key
  String? getString(String key) {
    return _preferences.getString(key);
  }

  /// Set a string value by key
  Future<bool> setString(String key, String value) {
    return _preferences.setString(key, value);
  }

  /// Get an int value by key
  int? getInt(String key) {
    return _preferences.getInt(key);
  }

  /// Set an int value by key
  Future<bool> setInt(String key, int value) {
    return _preferences.setInt(key, value);
  }

  /// Get a bool value by key
  bool? getBool(String key) {
    return _preferences.getBool(key);
  }

  /// Set a bool value by key
  Future<bool> setBool(String key, bool value) {
    return _preferences.setBool(key, value);
  }

  /// Get a double value by key
  double? getDouble(String key) {
    return _preferences.getDouble(key);
  }

  /// Set a double value by key
  Future<bool> setDouble(String key, double value) {
    return _preferences.setDouble(key, value);
  }

  /// Remove a value by key
  Future<bool> remove(String key) {
    return _preferences.remove(key);
  }

  /// Check if a key exists
  bool containsKey(String key) {
    return _preferences.containsKey(key);
  }

  /// Get privacy policy agreement status
  bool getPrivacyPolicyStatus() {
    return _preferences.getBool(_keyPrivacyPolicyStatus) ?? false;
  }

  /// Set privacy policy agreement status
  Future<bool> setPrivacyPolicyStatus(bool status) {
    return _preferences.setBool(_keyPrivacyPolicyStatus, status);
  }
}
