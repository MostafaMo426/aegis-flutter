import 'package:workmanager/workmanager.dart';

import 'workmanager_callback_dispatcher.dart';
import 'workmanager_tasks.dart';

/// Real registration, called once from bootstrap (see main.dart) --
/// requirement #4: "Workers must be registered during bootstrap." Android
/// enforces a 15-minute minimum interval for periodic WorkManager tasks;
/// actual execution timing beyond that minimum is never guaranteed
/// (Doze/App Standby/OEM battery managers all still apply, per the
/// Android Platform Specification's own disclosed, permanent limitation)
/// -- these intervals are the *requested* cadence, not a promise.
class WorkManagerRegistrar {
  WorkManagerRegistrar._();

  static Future<void> initializeAndRegisterAll() async {
    await Workmanager().initialize(callbackDispatcher);

    await Workmanager().registerPeriodicTask(
      WorkManagerTasks.aggregation,
      WorkManagerTasks.aggregation,
      frequency: const Duration(hours: 6),
      constraints: Constraints(
        networkType: NetworkType.notRequired,
        requiresBatteryNotLow: true,
      ),
    );

    await Workmanager().registerPeriodicTask(
      WorkManagerTasks.notification,
      WorkManagerTasks.notification,
      frequency: const Duration(hours: 6),
      constraints: Constraints(
        networkType: NetworkType.notRequired,
        requiresBatteryNotLow: true,
      ),
    );

    await Workmanager().registerPeriodicTask(
      WorkManagerTasks.backup,
      WorkManagerTasks.backup,
      frequency: const Duration(hours: 24),
      constraints: Constraints(
        networkType: NetworkType.notRequired,
        requiresBatteryNotLow: true,
        requiresStorageNotLow: true,
      ),
    );

    await Workmanager().registerPeriodicTask(
      WorkManagerTasks.patternEngine,
      WorkManagerTasks.patternEngine,
      frequency: const Duration(hours: 24),
      constraints: Constraints(
        networkType: NetworkType.notRequired,
        requiresBatteryNotLow: true,
      ),
    );
  }
}
