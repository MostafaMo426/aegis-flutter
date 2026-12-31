import '../../../../core/error/result.dart';
import '../entities/identity_entities.dart';
import '../entities/identity_snapshot.dart';

abstract interface class IdentityRepository {
  Future<Result<AlterEgo?>> getAlterEgo();

  Future<Result<AlterEgo>> saveAlterEgo(AlterEgo alterEgo);

  Future<Result<List<NonNegotiable>>> getActiveNonNegotiables();

  Future<Result<NonNegotiable>> createNonNegotiable(NonNegotiable nonNegotiable);

  Future<Result<NonNegotiableViolation>> logViolation(NonNegotiableViolation violation);

  Future<Result<int?>> getCurrentStreakDays(String nonNegotiableId, DateTime createdAt);

  Future<Result<IdentitySnapshot>> saveIdentitySnapshot(IdentitySnapshot snapshot);

  Future<Result<IdentitySnapshot?>> getLatestIdentitySnapshot();

  Future<Result<List<IdentitySnapshot>>> getIdentitySnapshotsSince(DateTime since);
}
