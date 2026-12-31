import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../native/permission_channel.dart';
import '../../../../services/export/data_export_service.dart';
import '../../../awareness/presentation/providers/awareness_providers.dart';
import '../../../court/presentation/providers/court_providers.dart';
import '../../../identity/presentation/providers/identity_providers.dart';
import '../../../mission/presentation/providers/mission_providers.dart';

final permissionChannelProvider = Provider<PermissionChannel>((ref) {
  return PermissionChannel();
});

final dataExportServiceProvider = Provider<DataExportService>((ref) {
  return DataExportService(
    missionRepository: ref.watch(missionRepositoryProvider),
    courtRepository: ref.watch(courtRepositoryProvider),
    identityRepository: ref.watch(identityRepositoryProvider),
  );
});

/// Aggregated permission-status snapshot for the Settings screen, refreshed
/// each time it's read via ref.refresh -- these are live system states,
/// not something to cache indefinitely.
class PermissionStatus {
  const PermissionStatus({
    required this.hasUsageAccess,
    required this.hasNotificationPermission,
    required this.isIgnoringBatteryOptimizations,
  });

  final bool hasUsageAccess;
  final bool hasNotificationPermission;
  final bool isIgnoringBatteryOptimizations;
}

final permissionStatusProvider = FutureProvider<PermissionStatus>((ref) async {
  final usageStatsChannel = ref.watch(usageStatsChannelProvider);
  final permissionChannel = ref.watch(permissionChannelProvider);

  final usageAccessResult = await usageStatsChannel.hasUsageAccess();
  final notificationResult = await permissionChannel.hasNotificationPermission();
  final batteryResult = await permissionChannel.isIgnoringBatteryOptimizations();

  return PermissionStatus(
    hasUsageAccess: usageAccessResult.when(success: (v) => v, failure: (_) => false),
    hasNotificationPermission: notificationResult.when(success: (v) => v, failure: (_) => false),
    isIgnoringBatteryOptimizations:
        batteryResult.when(success: (v) => v, failure: (_) => false),
  );
});
