/// App-wide constants. Anything that would otherwise be a magic number or
/// magic string scattered across features lives here instead, so a future
/// tuning pass (per the Event Processing Engine Spec's own admission that
/// its thresholds are proposed defaults) has one place to change.
library core.constants.app_constants;

class AppConstants {
  AppConstants._();

  static const String appName = 'AEGIS';
  static const String hiveSettingsBoxName = 'aegis_settings';
  static const String hiveNotificationPrefsBoxName = 'aegis_notification_prefs';
  static const String isarInstanceName = 'aegis_db';

  // Event Processing Engine Spec §6 — Drift Detection thresholds.
  static const int microDriftMinSeconds = 30;
  static const int microDriftMaxSeconds = 300;
  static const int majorDriftSingleSessionSeconds = 300;
  static const int majorDriftWindowMinutes = 15;
  static const int majorDriftMicroCountThreshold = 3;

  // Event Processing Engine Spec §7 — Ghost Time thresholds.
  static const int ghostTimeWindowMinutes = 3;
  static const int ghostTimeAppOpenThreshold = 4;
  static const int ghostTimeMaxEngagementSeconds = 45;
  static const int ghostTimeReopenThreshold = 3;
  static const int ghostTimeReopenWindowMinutes = 60;

  // Event Processing Engine Spec §8 — Operator State thresholds.
  static const int sleepingInactivityMinutes = 30;
  static const int idleInactivityMinutes = 10;
  static const double basicModeConfidenceCeiling = 0.70;

  // Basic Mode polling interval (Android Platform Spec §1).
  static const int usageStatsPollIntervalSeconds = 45;

  // Internal Court Tier 3 evidence-ratio thresholds (AI System Spec §2.2).
  static const double courtRatioProvenUpperBound = 0.5;
  static const double courtRatioInconclusiveUpperBound = 1.3;
  static const double courtRatioNotProvenUpperBound = 2.5;
}
