import 'package:hive_flutter/hive_flutter.dart';
import 'package:isar/isar.dart';

import '../../bootstrap/database_bootstrap.dart';
import '../constants/app_constants.dart';

/// The background isolate's own bootstrap. `workmanager`'s callback
/// dispatcher runs in a genuinely separate Dart isolate from the running
/// app -- it does not share memory, does not have the app's
/// ProviderContainer, and cannot reach `DatabaseBootstrap.isar` (that
/// getter throws if `_isarInstance` was never set in *this* isolate,
/// which it never will be, since isolates don't share static state). The
/// same is true of Hive's open boxes.
///
/// This class exists specifically to give every worker its own,
/// independently-opened Isar and Hive handles for the lifetime of a
/// single background task execution, reusing
/// `DatabaseBootstrap.openIsarInstance` (the shared schema/key logic)
/// rather than duplicating it.
class WorkManagerBootstrap {
  WorkManagerBootstrap._();

  static Isar? _isolateIsarInstance;
  static bool _hiveInitializedInIsolate = false;

  /// Idempotent within a single background isolate's lifetime: if this
  /// isolate already opened Isar earlier in the same task batch, reuse
  /// that handle rather than opening a second one.
  static Future<Isar> getOrOpenIsar() async {
    final existing = _isolateIsarInstance;
    if (existing != null) {
      return existing;
    }
    final opened = await DatabaseBootstrap.openIsarInstance();
    _isolateIsarInstance = opened;
    return opened;
  }

  /// Opens the same two Hive boxes the main isolate opens. Idempotent per
  /// isolate lifetime for the same reason as [getOrOpenIsar] above.
  static Future<void> ensureHiveOpen() async {
    if (_hiveInitializedInIsolate) return;
    await Hive.initFlutter();
    if (!Hive.isBoxOpen(AppConstants.hiveSettingsBoxName)) {
      await Hive.openBox<dynamic>(AppConstants.hiveSettingsBoxName);
    }
    if (!Hive.isBoxOpen(AppConstants.hiveNotificationPrefsBoxName)) {
      await Hive.openBox<dynamic>(AppConstants.hiveNotificationPrefsBoxName);
    }
    _hiveInitializedInIsolate = true;
  }
}
