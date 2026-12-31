# AEGIS — Build Impact Report: WorkManager Background Processing

---

## Files Created (14)

**Analytics domain/data extensions:**
- `lib/features/analytics/domain/entities/analytics_snapshot.dart`
- `lib/features/analytics/data/models/analytics_snapshot_model.dart`
- `lib/features/analytics/domain/entities/pattern_observation.dart`
- `lib/features/analytics/data/models/pattern_observation_model.dart`

**WorkManager infrastructure:**
- `lib/core/workmanager/workmanager_bootstrap.dart`
- `lib/core/workmanager/workmanager_tasks.dart`
- `lib/core/workmanager/workmanager_callback_dispatcher.dart`
- `lib/core/workmanager/workmanager_registrar.dart`
- `lib/core/workmanager/workers/aggregation_worker.dart`
- `lib/core/workmanager/workers/notification_worker.dart`
- `lib/core/workmanager/workers/backup_worker.dart`
- `lib/core/workmanager/workers/pattern_engine_worker.dart`

**Notifications:**
- `lib/services/notifications/notification_dispatcher.dart`
- `lib/services/notifications/notification_dedupe_store.dart`

## Files Modified (5)

- `lib/bootstrap/database_bootstrap.dart` -- extracted `openIsarInstance()` as a standalone, reusable static method; registered 2 new collections.
- `lib/services/scoring/analytics_service.dart` -- added `generateSnapshotForBucket` and `runDailyAggregation` (the real catch-up logic AggregationWorker calls).
- `lib/features/analytics/domain/repositories/analytics_repository.dart` -- added 3 snapshot methods.
- `lib/features/analytics/data/repositories/isar_analytics_repository.dart` -- implemented those 3 methods.
- `lib/main.dart` -- wired `WorkManagerRegistrar.initializeAndRegisterAll()` into bootstrap.
- `pubspec.yaml` -- added `flutter_local_notifications`.

---

## Architectural Decisions

**1. The isolate boundary is the load-bearing constraint of this entire phase, and it shaped everything else.** `workmanager` executes its callback in a genuinely separate Dart isolate with zero access to the running app's Riverpod `ProviderContainer` or its `Isar` instance. Every worker therefore constructs its own repository instances directly from an isolate-local `Isar` handle -- never through `ref.read(...)`. `WorkManagerBootstrap` exists specifically to give the background isolate its own independently-opened Isar/Hive handles, reusing `DatabaseBootstrap.openIsarInstance()` (now extracted as a shared static method) so the schema list can never silently drift between the two isolates' views of the database. This is a documented, supported Isar multi-isolate pattern, not a workaround.

**2. `AnalyticsSnapshot` is honestly scoped to Mission/Drift scores only**, not the full 9-score Phase 14 system. Identity Score, Learning Score, and Future Alignment Score all require subsystems (computed IdentitySnapshot vector, Knowledge Graph, Memory System) that don't exist in this codebase -- fabricating placeholder values for them would be exactly the "fake implementation pretending to be complete" the brief explicitly warned against. The entity is built to extend cleanly once those subsystems exist, not to pretend they already do.

**3. `PatternObservation`, not `Insight`.** The full `Insight` entity needs `sourceEventIds`/`sourceMemoryIds` provenance links (Decision 4) pointing at subsystems that don't exist yet. Rather than build an `Insight` with links to nothing real, `PatternEngineWorker` writes to a smaller, honest entity it can actually populate -- a real 7-day-vs-prior-7-day drift trend comparison, with a genuine minimum-sample-size gate (4+ snapshots per window) before it will produce an observation at all.

**4. Notification de-duplication was necessary, not optional, and reused previously-dead infrastructure.** Android's WorkManager minimum periodic interval is 15 minutes; without de-duplication, `NotificationWorker` would re-alert about the same at-risk Mission dozens of times a day. `NotificationDedupeStore` (a 24-hour cooldown per notification key) finally puts `hiveNotificationPrefsBoxName` to real use -- a box the last Build Readiness Report flagged as opened-but-never-read-or-written.

**5. `AggregationWorker`'s catch-up logic backfills from the most recent snapshot forward, not just "yesterday."** If the worker hasn't run in several days (device off, app killed, Doze deferral), it processes every missed day in order on the next run rather than silently skipping the gap. A fresh install with no prior snapshot caps backfill at ~13 months, matching the Security Specification's own hot-window default, rather than risking an unbounded first-run scan.

## Runtime Considerations

- All four periodic tasks are registered with `requiresBatteryNotLow: true` (Backup additionally requires `requiresStorageNotLow: true`) -- real Android `Constraints`, not decorative.
- Requested intervals (6h for Aggregation/Notification, 24h for Backup/Pattern Engine) are exactly that -- *requested*. Actual execution timing is still subject to Doze/App Standby/OEM battery managers, an already-disclosed permanent limitation, not something this phase changes.
- `NotificationDispatcher` registers a distinct Android notification channel (`aegis_mission_alerts`) from the Foreground Service's own persistent monitoring channel, so a user can mute one without muting the other at the OS level.
- No `AndroidManifest.xml` changes were needed -- `POST_NOTIFICATIONS` was already declared, and `workmanager` merges its own required permissions via its AAR automatically.

## Risks

- **Every worker silently swallows its own internal exceptions into a `false` return to WorkManager** (visible in `callbackDispatcher`'s outer `try/catch`) so a crash doesn't permanently orphan the task -- but this also means a genuine bug inside a worker currently has no visible surface for the user or developer beyond WorkManager's own retry/backoff behavior. Real logging/crash-reporting integration (already flagged as a pre-1.0 gap in the Development Roadmap) would close this.
- **`BackupWorker` produces an unencrypted JSON file automatically, on a schedule, with no user-facing warning at the moment it runs** -- unlike the manual Settings export, which shows a confirmation dialog first. This is a real, disclosed gap: automatic background export bypasses the Security Specification §4 warning that manual export correctly enforces. Worth a decision before this reaches real users: either suppress the warning by design (a local-only, on-device file is arguably lower-risk than a user-initiated share/upload) or add a first-run consent step specifically for automatic backups.
- **`PatternEngineWorker`'s trend comparison uses a simple mean-of-7-vs-mean-of-7**, which is real and honest but statistically naive (no variance/significance testing) -- adequate as the disclosed "scaffolding" this phase asked for, not adequate as a final Pattern Engine.

## Remaining Gaps (unchanged from the prior Build Readiness Report, not touched this phase)

- No UI for adding Objectives/Actions, no Mission delete UI, `MissionStatusRollup` still unwired to the Dashboard hero.
- **A pre-existing architectural finding surfaced by this phase's mandatory re-audit, not introduced by it**: `services/rule_engine/court_verdict_engine.dart` and `features/court/domain/usecases/resolve_court_case.dart` import each other -- the engine takes Court's own domain entities as parameters, and the use case calls the engine. This isn't a Dart compile error (the language permits it) and isn't new to this phase, but it's a genuine structural smell: `CourtVerdictEngine` isn't actually a reusable cross-feature service, it's Court-specific logic that happens to live in a shared folder. The same likely applies to `MissionGuardianEngine`. Recommended fix, not applied here since it's out of scope for a WorkManager-focused phase: relocate both into their respective features' own `domain/services/` folders.
- The Domain Event Bus remains write-only (still zero subscribers) -- this phase's workers were a natural opportunity to add real subscribers (e.g., `MissionCompletedEvent` triggering an immediate aggregation nudge rather than waiting for the next 6-hour cycle), but doing so wasn't part of the explicit requirements list, so it wasn't added speculatively.

No feature work outside the stated WorkManager scope was undertaken this phase.
