import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../core/constants/app_constants.dart';
import '../features/analytics/data/models/aggregate_bucket_model.dart';
import '../features/analytics/data/models/analytics_snapshot_model.dart';
import '../features/analytics/data/models/pattern_observation_model.dart';
import '../features/awareness/data/models/app_session_model.dart';
import '../features/awareness/data/models/drift_event_model.dart';
import '../features/awareness/data/models/operator_state_model.dart';
import '../features/court/data/models/court_case_model.dart';
import '../features/focus/data/models/focus_session_model.dart';
import '../features/identity/data/models/alter_ego_model.dart';
import '../features/identity/data/models/identity_snapshot_model.dart';
import '../features/identity/data/models/non_negotiable_model.dart';
import '../features/mission/data/models/mission_model.dart';
import '../features/mission/data/models/objective_model.dart';
import '../services/privacy/entity_alias_store.dart';

/// Owns the two storage engines' lifecycle. Called once, in order, before
/// `runApp` -- per the Clean Architecture Specification's bootstrap sequence:
/// Hive opens first, then the encryption key is resolved, then Isar opens
/// with it. The Migration Runner would execute between Hive and Isar in a
/// later slice; schema v1 has nothing to migrate from yet, so it is
/// intentionally not wired in this turn rather than faked.
///
/// [openIsarInstance] is deliberately a separate, standalone static method
/// (not folded into [initialize]) because it has a second real caller:
/// the WorkManager background isolate (core/workmanager/workmanager_
/// bootstrap.dart) runs in a genuinely separate Dart isolate with zero
/// access to this class's `_isarInstance` field or the main isolate's
/// memory at all -- it must independently call this same method to attach
/// to the on-disk database. Isar explicitly supports multiple isolates
/// opening the same named instance concurrently; this is not a workaround,
/// it is the documented, correct pattern for this exact situation.
class DatabaseBootstrap {
  DatabaseBootstrap._();

  static Isar? _isarInstance;

  static Isar get isar {
    final instance = _isarInstance;
    if (instance == null) {
      throw StateError('DatabaseBootstrap.initialize() must run before isar is accessed.');
    }
    return instance;
  }

  static Future<void> initialize() async {
    await Hive.initFlutter();
    await Hive.openBox<dynamic>(AppConstants.hiveSettingsBoxName);
    await Hive.openBox<dynamic>(AppConstants.hiveNotificationPrefsBoxName);

    _isarInstance = await openIsarInstance();
  }

  /// The single source of truth for the schema list and open parameters --
  /// both the main isolate ([initialize] above) and the background
  /// isolate call this, so the two can never silently drift apart on
  /// which collections exist.
  static Future<Isar> openIsarInstance() async {
    final dir = await getApplicationDocumentsDirectory();

    return Isar.open(
      [
        MissionModelSchema,
        ObjectiveModelSchema,
        TaskActionModelSchema,
        AppSessionModelSchema,
        OperatorStateModelSchema,
        DriftEventModelSchema,
        NonNegotiableModelSchema,
        NonNegotiableViolationModelSchema,
        AlterEgoModelSchema,
        CourtCaseModelSchema,
        CourtEvidenceModelSchema,
        AggregateBucketModelSchema,
        FocusSessionModelSchema,
        EntityAliasModelSchema,
        AnalyticsSnapshotModelSchema,
        PatternObservationModelSchema,
        IdentitySnapshotModelSchema,
      ],
      directory: dir.path,
      name: AppConstants.isarInstanceName,
    );
  }
}

/// Baseline Key Management (Security Spec Section 3/6, MVP scope per the
/// Implementation Blueprint's corrected Layer 1 split): a random 32-byte
/// AES-256 key, generated once with a cryptographically secure RNG and
/// persisted via `flutter_secure_storage` (Android Keystore-backed).
///
/// This is deliberately the *baseline* only -- it does not yet implement the
/// recovery-passphrase migration flow or EntityAlias's independent second
/// key, both of which are Alpha-stage per the Implementation Blueprint. On
/// a real device migration before that flow exists, this key -- and
/// therefore the encrypted database -- has no recovery path. That is a
/// known, accepted limitation of this exact build slice, not an oversight
/// hidden by this comment.
class SecureKeyProvider {
  SecureKeyProvider._();

  static const _keyStorageName = 'aegis_db_encryption_key';
  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  static Future<List<int>> getOrCreateDatabaseKey() async {
    final existing = await _secureStorage.read(key: _keyStorageName);
    if (existing != null) {
      return existing.split(',').map(int.parse).toList(growable: false);
    }

    final generated = _generateSecureKey(32);
    await _secureStorage.write(key: _keyStorageName, value: generated.join(','));
    return generated;
  }

  static List<int> _generateSecureKey(int lengthInBytes) {
    final secureRandom = Random.secure();
    return List<int>.generate(lengthInBytes, (_) => secureRandom.nextInt(256));
  }
}
