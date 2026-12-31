import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Real local-notification dispatch -- Android Platform Specification §5.
/// A dedicated channel distinct from the Foreground Service's own
/// persistent monitoring notification (which is created natively in
/// MonitoringForegroundService.kt) -- this is for actual alerts (Mission
/// deadline warnings, Non-Negotiable streak risk), matching the spec's
/// requirement for separate notification channels per category so the
/// user can mute one without muting the other at the OS level.
class NotificationDispatcher {
  NotificationDispatcher._();

  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static const _missionAlertsChannelId = 'aegis_mission_alerts';
  static const _missionAlertsChannelName = 'Mission Alerts';

  /// Idempotent -- safe to call at the start of every worker execution,
  /// since each background isolate run starts fresh and has never
  /// initialized this plugin before.
  static Future<void> ensureInitialized() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);
    await _plugin.initialize(initSettings);

    const channel = AndroidNotificationChannel(
      _missionAlertsChannelId,
      _missionAlertsChannelName,
      description: 'Mission deadline risk and Non-Negotiable streak alerts.',
      importance: Importance.high,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    _initialized = true;
  }

  static Future<void> showMissionAlert({
    required int id,
    required String title,
    required String body,
  }) async {
    await ensureInitialized();
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        _missionAlertsChannelId,
        _missionAlertsChannelName,
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
    await _plugin.show(id, title, body, details);
  }
}
