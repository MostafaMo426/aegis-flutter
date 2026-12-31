import 'package:workmanager/workmanager.dart';

import 'workers/aggregation_worker.dart';
import 'workers/backup_worker.dart';
import 'workers/notification_worker.dart';
import 'workers/pattern_engine_worker.dart';
import 'workmanager_bootstrap.dart';
import 'workmanager_tasks.dart';

/// The single entry point `workmanager` invokes whenever Android runs a
/// scheduled background task. Must be a top-level function (not a class
/// method, not a closure) annotated exactly like this, per the
/// `workmanager` package's own requirement -- the Android side calls back
/// into a fresh Dart isolate at this specific symbol, which is why every
/// dependency this dispatcher needs must be constructed fresh here rather
/// than referencing anything from the running app's object graph.
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      final isar = await WorkManagerBootstrap.getOrOpenIsar();

      switch (task) {
        case WorkManagerTasks.aggregation:
          final result = await AggregationWorker(isar).run();
          return result.isSuccess;

        case WorkManagerTasks.notification:
          final result = await NotificationWorker(isar).run();
          return result.isSuccess;

        case WorkManagerTasks.backup:
          final result = await BackupWorker(isar).run();
          return result.isSuccess;

        case WorkManagerTasks.patternEngine:
          final result = await PatternEngineWorker(isar).run();
          return result.isSuccess;

        default:
          // An unrecognized task name reaching this dispatcher is a real
          // signal something is misconfigured (a stale registration from
          // a previous app version, for instance) -- reported as a
          // failure so WorkManager's own retry/backoff policy applies,
          // rather than silently swallowed as success.
          return false;
      }
    } catch (e) {
      // Any uncaught exception anywhere in a worker's real logic still
      // needs to resolve this Future to false, or WorkManager considers
      // the task permanently and silently lost rather than eligible for
      // its normal retry policy.
      return false;
    }
  });
}
