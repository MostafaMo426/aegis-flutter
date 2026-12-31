import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/services.dart';

import '../core/error/result.dart';

/// Wraps the permission flows Onboarding needs, per Android Platform
/// Specification §9's permission model and ordering. POST_NOTIFICATIONS
/// uses the standard `permission_handler` runtime-dialog path; battery
/// optimization uses a dedicated platform channel since it requires a
/// specific system intent (ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS)
/// that `permission_handler` doesn't model as a normal permission.
class PermissionChannel {
  PermissionChannel({MethodChannel? batteryChannel})
      : _batteryChannel =
            batteryChannel ?? const MethodChannel('com.aegis.app/battery_optimization');

  final MethodChannel _batteryChannel;

  Future<Result<bool>> hasNotificationPermission() async {
    try {
      final status = await Permission.notification.status;
      return Result.success(status.isGranted);
    } catch (e) {
      return Result.failure(NativeChannelFailure('Notification permission check failed: $e'));
    }
  }

  Future<Result<bool>> requestNotificationPermission() async {
    try {
      final status = await Permission.notification.request();
      return Result.success(status.isGranted);
    } catch (e) {
      return Result.failure(NativeChannelFailure('Notification permission request failed: $e'));
    }
  }

  Future<Result<bool>> isIgnoringBatteryOptimizations() async {
    try {
      final result = await _batteryChannel.invokeMethod<bool>('isIgnoringBatteryOptimizations');
      return Result.success(result ?? false);
    } on PlatformException catch (e) {
      return Result.failure(NativeChannelFailure('Battery optimization check failed: ${e.message}'));
    }
  }

  /// Requests exemption, framed honestly per Android Platform Spec §7:
  /// this improves reliability, it does not guarantee it.
  Future<Result<void>> requestIgnoreBatteryOptimizations() async {
    try {
      await _batteryChannel.invokeMethod<void>('requestIgnoreBatteryOptimizations');
      return Result.success(null);
    } on PlatformException catch (e) {
      return Result.failure(
        NativeChannelFailure('Battery optimization request failed: ${e.message}'),
      );
    }
  }
}
