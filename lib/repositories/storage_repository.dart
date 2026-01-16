// lib/repositories/storage_repository.dart
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageRepository {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<bool> saveString(String key, String value) {
    return _prefs.setString(key, value);
  }

  Future<bool> saveJsonList(String key, List<Map<String, dynamic>> jsonList) {
    final jsonString = jsonEncode(jsonList);
    return saveString(key, jsonString);
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  List<Map<String, dynamic>>? getJsonList(String key) {
    final jsonString = getString(key);
    if (jsonString == null) return null;
    return (jsonDecode(jsonString) as List).cast<Map<String, dynamic>>();
  }

  Future<bool> remove(String key) {
    return _prefs.remove(key);
  }

  Future<bool> clearAll() {
    return _prefs.clear();
  }
}
