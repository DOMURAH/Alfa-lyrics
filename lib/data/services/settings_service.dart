import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String _accentColorKey = 'accent_color';
  static const String _animationSpeedKey = 'animation_speed';
  static const String _fontSizeKey = 'font_size';
  static const String _editorModeKey = 'editor_mode';
  static const String _askEditorKey = 'ask_editor_each_time';
  static const String _notificationsEnabledKey = 'notifications_enabled';
  static const String _dailyReminderEnabledKey = 'daily_reminder_enabled';
  static const String _notificationHourKey = 'notification_hour';
  static const String _notificationMinuteKey = 'notification_minute';

  static late SharedPreferences _preferences;

  static Future<void> initialize() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static String getAccentColor() {
    return _preferences.getString(_accentColorKey) ?? '0xFF12D8FF';
  }

  static Future<void> saveAccentColor(String value) async {
    await _preferences.setString(_accentColorKey, value);
  }

  static double getAnimationSpeed() {
    return _preferences.getDouble(_animationSpeedKey) ?? 1.0;
  }

  static Future<void> saveAnimationSpeed(double value) async {
    await _preferences.setDouble(_animationSpeedKey, value);
  }

  static double getFontSize() {
    return _preferences.getDouble(_fontSizeKey) ?? 16.0;
  }

  static Future<void> saveFontSize(double value) async {
    await _preferences.setDouble(_fontSizeKey, value);
  }

  static String? getEditorMode() {
    return _preferences.getString(_editorModeKey);
  }

  static Future<void> saveEditorMode(String? value) async {
    if (value == null) {
      await _preferences.remove(_editorModeKey);
    } else {
      await _preferences.setString(_editorModeKey, value);
    }
  }

  static bool shouldAskEditorEachTime() {
    return _preferences.getBool(_askEditorKey) ?? false;
  }

  static Future<void> saveAskEditorEachTime(bool value) async {
    await _preferences.setBool(_askEditorKey, value);
  }

  static bool areNotificationsEnabled() {
    return _preferences.getBool(_notificationsEnabledKey) ?? true;
  }

  static Future<void> saveNotificationsEnabled(bool value) async {
    await _preferences.setBool(_notificationsEnabledKey, value);
  }

  static bool isDailyReminderEnabled() {
    return _preferences.getBool(_dailyReminderEnabledKey) ?? true;
  }

  static Future<void> saveDailyReminderEnabled(bool value) async {
    await _preferences.setBool(_dailyReminderEnabledKey, value);
  }

  static int getNotificationHour() {
    return _preferences.getInt(_notificationHourKey) ?? 8;
  }

  static Future<void> saveNotificationHour(int value) async {
    await _preferences.setInt(_notificationHourKey, value);
  }

  static int getNotificationMinute() {
    return _preferences.getInt(_notificationMinuteKey) ?? 0;
  }

  static Future<void> saveNotificationMinute(int value) async {
    await _preferences.setInt(_notificationMinuteKey, value);
  }
}
