import 'package:flutter/services.dart';

import '../core/error/result.dart';

/// Dart-side wrapper for the native UsageStatsChannel -- Android Platform
/// Specification §1. Every method here does the minimum work of calling
/// across the platform channel and parsing whatever the native side sends;
/// it holds no business logic of its own. Classification (Mission/Neutral/
/// Recovery/Drift) happens above this layer, in AppSessionSyncService,
/// never here.
class UsageStatsChannel {
  UsageStatsChannel({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel('com.aegis.app/usage_stats');

  final MethodChannel _channel;

  /// True if PACKAGE_USAGE_STATS has actually been granted -- this is a
  /// special permission with no runtime dialog, so this check is what
  /// drives whether the app shows "re-grant Usage Access" (Android
  /// Platform Spec §1) rather than assuming a prior grant still holds.
  Future<Result<bool>> hasUsageAccess() async {
    try {
      final granted = await _channel.invokeMethod<bool>('hasUsageAccess');
      return Result.success(granted ?? false);
    } on PlatformException catch (e) {
      return Result.failure(NativeChannelFailure('hasUsageAccess failed: ${e.message}'));
    }
  }

  /// Opens the system Usage Access settings screen via a deep link, since
  /// this permission has no standard runtime request flow (Android
  /// Platform Spec §1).
  Future<Result<void>> openUsageAccessSettings() async {
    try {
      await _channel.invokeMethod<void>('openUsageAccessSettings');
      return Result.success(null);
    } on PlatformException catch (e) {
      return Result.failure(
        NativeChannelFailure('openUsageAccessSettings failed: ${e.message}'),
      );
    }
  }

  /// Returns raw foreground-app usage events since [since], each shaped as
  /// {packageName, appName, timestamp, eventType} where eventType is
  /// "foreground" or "background" -- the raw MOVE_TO_FOREGROUND/
  /// MOVE_TO_BACKGROUND signal Android Platform Spec §1 describes.
  /// Normalization/classification into AppSession happens in
  /// AppSessionSyncService, not here.
  Future<Result<List<RawUsageEvent>>> queryEventsSince(DateTime since) async {
    try {
      final raw = await _channel.invokeMethod<List<dynamic>>(
        'queryEventsSince',
        {'sinceMillis': since.millisecondsSinceEpoch},
      );
      if (raw == null) {
        return Result.success(const []);
      }
      final events = raw
          .cast<Map<dynamic, dynamic>>()
          .map(
            (e) => RawUsageEvent(
              packageName: e['packageName'] as String,
              appName: e['appName'] as String,
              timestamp: DateTime.fromMillisecondsSinceEpoch(e['timestamp'] as int),
              isForeground: (e['eventType'] as String) == 'foreground',
            ),
          )
          .toList();
      return Result.success(events);
    } on PlatformException catch (e) {
      return Result.failure(NativeChannelFailure('queryEventsSince failed: ${e.message}'));
    }
  }
}

class RawUsageEvent {
  const RawUsageEvent({
    required this.packageName,
    required this.appName,
    required this.timestamp,
    required this.isForeground,
  });

  final String packageName;
  final String appName;
  final DateTime timestamp;
  final bool isForeground;
}
