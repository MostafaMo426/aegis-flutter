import '../../../../core/error/result.dart';
import '../entities/identity_snapshot.dart';
import '../repositories/identity_repository.dart';
import '../services/identity_vector_service.dart';

class RecordIdentitySnapshot {
  const RecordIdentitySnapshot(this._service);

  final IdentityVectorService _service;

  Future<Result<IdentitySnapshot>> call({required IdentitySnapshotTrigger trigger}) {
    return _service.computeAndSave(trigger: trigger);
  }
}

/// Momentum = delta per attribute between the two most recent snapshots.
/// Only computed for attributes present (non-null) in both.
class ComputeIdentityMomentum {
  const ComputeIdentityMomentum(this._repository);

  final IdentityRepository _repository;

  Future<Result<IdentityMomentum?>> call() async {
    final since = DateTime.now().subtract(const Duration(days: 90));
    final snapshotsResult = await _repository.getIdentitySnapshotsSince(since);
    if (snapshotsResult.isFailure) {
      return Result.failure(snapshotsResult.failure);
    }

    final snapshots = snapshotsResult.data;
    if (snapshots.length < 2) {
      return Result.success(null);
    }

    final previous = snapshots[snapshots.length - 2];
    final latest = snapshots[snapshots.length - 1];

    final deltas = <String, double>{};
    final latestAttrs = latest.attributesByName;
    final previousAttrs = previous.attributesByName;

    for (final key in latestAttrs.keys) {
      final latestValue = latestAttrs[key];
      final previousValue = previousAttrs[key];
      if (latestValue != null && previousValue != null) {
        deltas[key] = latestValue - previousValue;
      }
    }

    return Result.success(
      IdentityMomentum(
        previousSnapshotId: previous.id,
        latestSnapshotId: latest.id,
        identityScoreDelta: latest.identityScore - previous.identityScore,
        attributeDeltas: deltas,
      ),
    );
  }
}

class IdentityMomentum {
  const IdentityMomentum({
    required this.previousSnapshotId,
    required this.latestSnapshotId,
    required this.identityScoreDelta,
    required this.attributeDeltas,
  });

  final String previousSnapshotId;
  final String latestSnapshotId;
  final double identityScoreDelta;
  final Map<String, double> attributeDeltas;
}

/// Gap = desired minus current, per attribute -- only computable where
/// BOTH a real, user-stated desired value (AlterEgo.desiredAttributes)
/// AND a real, computed current value (latest IdentitySnapshot) exist.
class ComputeIdentityGap {
  const ComputeIdentityGap(this._repository);

  final IdentityRepository _repository;

  Future<Result<Map<String, double>?>> call() async {
    final alterEgoResult = await _repository.getAlterEgo();
    if (alterEgoResult.isFailure) {
      return Result.failure(alterEgoResult.failure);
    }
    final alterEgo = alterEgoResult.data;
    if (alterEgo == null || alterEgo.desiredAttributes.isEmpty) {
      return Result.success(null);
    }

    final latestResult = await _repository.getLatestIdentitySnapshot();
    if (latestResult.isFailure) {
      return Result.failure(latestResult.failure);
    }
    final latest = latestResult.data;
    if (latest == null) {
      return Result.success(null);
    }

    final currentAttrs = latest.attributesByName;
    final gaps = <String, double>{};
    for (final entry in alterEgo.desiredAttributes.entries) {
      final currentValue = currentAttrs[entry.key];
      if (currentValue != null) {
        gaps[entry.key] = entry.value - currentValue;
      }
    }

    return Result.success(gaps.isEmpty ? null : gaps);
  }
}
