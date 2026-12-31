import 'package:isar/isar.dart';

import '../../../core/error/result.dart';
import '../../../features/analytics/data/repositories/isar_analytics_repository.dart';
import '../../../features/awareness/data/repositories/isar_awareness_repository.dart';
import '../../../services/scoring/analytics_service.dart';

/// The fully-functional worker per this phase's requirements: recomputes
/// AggregateBuckets, finalizes any un-finalized past days (with real
/// catch-up if the worker missed several days), and generates
/// AnalyticsSnapshots from them -- all without any dependency on the
/// Dashboard, or any other UI, ever being open. Constructs its own
/// repository instances directly from the isolate-local Isar handle it's
/// given, rather than going through Riverpod, since the background
/// isolate has no ProviderContainer at all (Clean Architecture
/// Specification §12's WorkManager section, combined with the isolate
/// constraint documented in WorkManagerBootstrap).
class AggregationWorker {
  const AggregationWorker(this._isar);

  final Isar _isar;

  /// Returns the number of days actually finalized+snapshotted this run
  /// (0 is a normal, common outcome when already caught up -- not a
  /// failure), or a Failure if something genuinely went wrong.
  Future<Result<int>> run() async {
    final awarenessRepository = IsarAwarenessRepository(_isar);
    final analyticsRepository = IsarAnalyticsRepository(_isar);
    final analyticsService = AnalyticsService(
      awarenessRepository: awarenessRepository,
      analyticsRepository: analyticsRepository,
    );

    return analyticsService.runDailyAggregation();
  }
}
