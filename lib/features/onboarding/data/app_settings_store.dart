import 'package:hive/hive.dart';

import '../../../core/constants/app_constants.dart';

/// Thin wrapper over the Hive settings box -- per the Clean Architecture
/// Specification, Hive is for lightweight key-value state (settings,
/// feature flags), never for anything relational/queryable. This is the
/// concrete home for `onboardingComplete` and `monitoringMode`, which the
/// GoRouter guard and Settings screen both read.
class AppSettingsStore {
  AppSettingsStore(this._box);

  final Box<dynamic> _box;

  static const _onboardingCompleteKey = 'onboardingComplete';
  static const _monitoringModeKey = 'monitoringMode';

  bool get onboardingComplete => _box.get(_onboardingCompleteKey, defaultValue: false) as bool;

  Future<void> setOnboardingComplete(bool value) {
    return _box.put(_onboardingCompleteKey, value);
  }

  /// 'basic' or 'advanced' -- Decision 1. This MVP slice only ever writes
  /// 'basic', since Advanced Mode/Accessibility is a later, sideload-flavor
  /// slice per the Implementation Blueprint, but the field is real and
  /// forward-compatible with that later value.
  String get monitoringMode => _box.get(_monitoringModeKey, defaultValue: 'basic') as String;

  Future<void> setMonitoringMode(String value) {
    return _box.put(_monitoringModeKey, value);
  }
}

/// Factory reading the already-opened box from DatabaseBootstrap -- no
/// re-opening, since Hive.openBox is only safe to call once per box name
/// per process.
AppSettingsStore createAppSettingsStore() {
  return AppSettingsStore(Hive.box<dynamic>(AppConstants.hiveSettingsBoxName));
}
