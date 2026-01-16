// lib/providers/settings_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, Map<String, dynamic>>((ref) {
  return SettingsNotifier();
});

class SettingsNotifier extends StateNotifier<Map<String, dynamic>> {
  SettingsNotifier()
      : super({
          'currency': 'USD',
          'theme': 'system',
          'firstLaunch': true,
          'notificationEnabled': true,
          'autoBackup': false,
        });

  void updateSetting(String key, dynamic value) {
    state = {...state, key: value};
  }

  void updateMultipleSettings(Map<String, dynamic> updates) {
    state = {...state, ...updates};
  }
}
