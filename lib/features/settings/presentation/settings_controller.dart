import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppSettings {
  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.language = 'en',
    this.pushNotificationsEnabled = true,
  });

  final ThemeMode themeMode;
  final String language;
  final bool pushNotificationsEnabled;

  AppSettings copyWith({
    ThemeMode? themeMode,
    String? language,
    bool? pushNotificationsEnabled,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
      pushNotificationsEnabled: pushNotificationsEnabled ?? this.pushNotificationsEnabled,
    );
  }
}

/// Local-only device preferences (not synced to the backend).
class SettingsController extends Notifier<AppSettings> {
  @override
  AppSettings build() => const AppSettings();

  void setThemeMode(ThemeMode mode) => state = state.copyWith(themeMode: mode);

  void setLanguage(String language) => state = state.copyWith(language: language);

  void setPushNotificationsEnabled(bool enabled) =>
      state = state.copyWith(pushNotificationsEnabled: enabled);
}

final settingsControllerProvider = NotifierProvider<SettingsController, AppSettings>(
  SettingsController.new,
);
