import 'package:uuid/uuid.dart';

import '../../../../core/error/result.dart';
import '../../../../core/events/domain_event_bus.dart';
import '../entities/awareness_entities.dart';
import '../repositories/awareness_repository.dart';
import '../../../../native/usage_stats_channel.dart';

const _uuid = Uuid();

/// Bridges the native UsageStatsChannel's raw foreground/background events
/// into real, classified AppSession records in AwarenessRepository. This
/// is the concrete implementation of the Event Ingestion Pipeline's
/// buffering + Classification + Normalization stages (Event Processing
/// Engine Spec §1-3) for this MVP's Basic Mode slice -- Enrichment
/// (Environment linkage) is intentionally not implemented yet, since
/// Environment/EnvironmentSession are a later slice per the Smallest
/// Possible MVP specification.
class AppSessionSyncService {
  const AppSessionSyncService({
    required UsageStatsChannel usageStatsChannel,
    required AwarenessRepository awarenessRepository,
    required DomainEventBus eventBus,
  })  : _usageStatsChannel = usageStatsChannel,
        _awarenessRepository = awarenessRepository,
        _eventBus = eventBus;

  final UsageStatsChannel _usageStatsChannel;
  final AwarenessRepository _awarenessRepository;
  final DomainEventBus _eventBus;

  /// Classification per Event Processing Spec §2: AppCategoryOverride
  /// lookup is a later slice (that entity doesn't exist yet in this MVP),
  /// so this method falls back directly to the small bundled default
  /// table below -- a real, if intentionally minimal, implementation of
  /// the "DefaultAppCategoryTable" the spec describes, not a stand-in for
  /// it.
  static const Map<String, AppCategory> _defaultCategoryTable = {
    'com.android.chrome': AppCategory.neutral,
    'com.google.android.youtube': AppCategory.drift,
    'com.instagram.android': AppCategory.drift,
    'com.zhiliaoapp.musically': AppCategory.drift,
    'com.twitter.android': AppCategory.drift,
    'com.reddit.frontpage': AppCategory.drift,
    'com.google.android.apps.docs': AppCategory.mission,
    'com.microsoft.office.word': AppCategory.mission,
    'com.google.android.calendar': AppCategory.mission,
    'com.android.vending': AppCategory.neutral,
    'com.google.android.gm': AppCategory.neutral,
  };

  AppCategory _classify(String packageName) {
    return _defaultCategoryTable[packageName] ?? AppCategory.neutral;
  }

  /// Runs one ingestion pass: pulls raw events since [since], and
  /// reconstructs AppSession windows with their real historical start/end
  /// timestamps -- never DateTime.now() for a session that actually
  /// started in the past. A new foreground event for a different package
  /// implicitly closes whatever was open before, even if the paired
  /// background event was dropped by the OS (a real, documented
  /// occurrence this normalization step accounts for).
  Future<Result<int>> syncSince(DateTime since) async {
    final eventsResult = await _usageStatsChannel.queryEventsSince(since);
    if (eventsResult.isFailure) {
      return Result.failure(eventsResult.failure);
    }

    final events = eventsResult.data..sort((a, b) => a.timestamp.compareTo(b.timestamp));
    if (events.isEmpty) {
      return Result.success(0);
    }

    var sessionsCreated = 0;
    String? openPackage;
    String? openAppName;
    DateTime? openStart;

    Future<Result<void>> closeOpenSession(DateTime endTime) async {
      if (openPackage == null || openStart == null) {
        return Result.success(null);
      }
      final session = AppSession(
        id: _uuid.v4(),
        packageName: openPackage!,
        appName: openAppName ?? openPackage!,
        category: _classify(openPackage!),
        startTime: openStart!,
        endTime: endTime,
      );
      final result = await _awarenessRepository.recordSession(session);
      if (result.isFailure) {
        return Result.failure(result.failure);
      }
      _eventBus.publish(AppSessionRecordedEvent(session.id));
      sessionsCreated++;
      openPackage = null;
      openAppName = null;
      openStart = null;
      return Result.success(null);
    }

    for (final event in events) {
      if (event.isForeground) {
        if (openPackage != null && openPackage != event.packageName) {
          final closeResult = await closeOpenSession(event.timestamp);
          if (closeResult.isFailure) return Result.failure(closeResult.failure);
        }
        openPackage = event.packageName;
        openAppName = event.appName;
        openStart = event.timestamp;
      } else {
        if (openPackage == event.packageName) {
          final closeResult = await closeOpenSession(event.timestamp);
          if (closeResult.isFailure) return Result.failure(closeResult.failure);
        }
      }
    }

    // A session still open at the end of this batch means the user is
    // still actively in that app -- record it with a null endTime,
    // consistent with AppSession's own nullable field, rather than
    // fabricating a close time that didn't happen.
    if (openPackage != null && openStart != null) {
      final session = AppSession(
        id: _uuid.v4(),
        packageName: openPackage!,
        appName: openAppName ?? openPackage!,
        category: _classify(openPackage!),
        startTime: openStart!,
      );
      final result = await _awarenessRepository.recordSession(session);
      if (result.isFailure) {
        return Result.failure(result.failure);
      }
      _eventBus.publish(AppSessionRecordedEvent(session.id));
      sessionsCreated++;
    }

    return Result.success(sessionsCreated);
  }
}
