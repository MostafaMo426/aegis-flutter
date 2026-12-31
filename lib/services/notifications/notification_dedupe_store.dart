import 'package:hive/hive.dart';

import '../../core/constants/app_constants.dart';

/// Real de-duplication so NotificationWorker never re-alerts about the
/// same at-risk Mission on every periodic run (Android's minimum periodic
/// WorkManager interval is 15 minutes -- without this, a user would be
/// alerted about the same Mission dozens of times a day). This is
/// intentionally minimal: a per-key "last notified at" timestamp with a
/// fixed cooldown, not the full NotificationPreferences entity (quiet
/// hours, per-category daily caps) the Database Model Specification
/// describes -- that's real future work once NotificationPreferences
/// itself exists. This also finally puts `hiveNotificationPrefsBoxName`
/// to real use -- it was flagged as opened-but-unused dead infrastructure
/// in the prior Build Readiness Report; this is its first genuine reader
/// and writer.
class NotificationDedupeStore {
  NotificationDedupeStore(this._box);

  final Box<dynamic> _box;

  static const _cooldown = Duration(hours: 24);

  factory NotificationDedupeStore.fromOpenBox() {
    return NotificationDedupeStore(Hive.box<dynamic>(AppConstants.hiveNotificationPrefsBoxName));
  }

  bool shouldNotify(String key) {
    final lastNotifiedMillis = _box.get('last_notified_$key') as int?;
    if (lastNotifiedMillis == null) return true;
    final lastNotified = DateTime.fromMillisecondsSinceEpoch(lastNotifiedMillis);
    return DateTime.now().difference(lastNotified) >= _cooldown;
  }

  Future<void> markNotified(String key) {
    return _box.put('last_notified_$key', DateTime.now().millisecondsSinceEpoch);
  }
}
