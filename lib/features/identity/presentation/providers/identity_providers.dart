import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/events/event_bus_provider.dart';
import '../../../../core/providers/isar_provider.dart';
import '../../../awareness/presentation/providers/awareness_providers.dart';
import '../../../mission/presentation/providers/mission_providers.dart';
import '../../data/repositories/isar_identity_repository.dart';
import '../../domain/entities/identity_entities.dart';
import '../../domain/entities/identity_snapshot.dart';
import '../../domain/repositories/identity_repository.dart';
import '../../domain/services/identity_vector_service.dart';
import '../../domain/usecases/identity_snapshot_usecases.dart';
import '../../domain/usecases/non_negotiable_usecases.dart';

final identityRepositoryProvider = Provider<IdentityRepository>((ref) {
  return IsarIdentityRepository(ref.watch(isarProvider));
});

final createNonNegotiableProvider = Provider<CreateNonNegotiable>((ref) {
  return CreateNonNegotiable(ref.watch(identityRepositoryProvider));
});

final logNonNegotiableViolationProvider = Provider<LogNonNegotiableViolation>((ref) {
  return LogNonNegotiableViolation(
    ref.watch(identityRepositoryProvider),
    ref.watch(domainEventBusProvider),
  );
});

final identityVectorServiceProvider = Provider<IdentityVectorService>((ref) {
  return IdentityVectorService(
    identityRepository: ref.watch(identityRepositoryProvider),
    missionRepository: ref.watch(missionRepositoryProvider),
    awarenessRepository: ref.watch(awarenessRepositoryProvider),
  );
});

final recordIdentitySnapshotProvider = Provider<RecordIdentitySnapshot>((ref) {
  return RecordIdentitySnapshot(ref.watch(identityVectorServiceProvider));
});

final computeIdentityMomentumProvider = Provider<ComputeIdentityMomentum>((ref) {
  return ComputeIdentityMomentum(ref.watch(identityRepositoryProvider));
});

final computeIdentityGapProvider = Provider<ComputeIdentityGap>((ref) {
  return ComputeIdentityGap(ref.watch(identityRepositoryProvider));
});

class AlterEgoNotifier extends AsyncNotifier<AlterEgo?> {
  @override
  Future<AlterEgo?> build() async {
    final result = await ref.read(identityRepositoryProvider).getAlterEgo();
    return result.when(success: (alterEgo) => alterEgo, failure: (f) => throw f);
  }

  Future<void> save({
    required String name,
    required String missionStatement,
    required List<String> values,
    Map<String, double>? desiredAttributes,
  }) async {
    final alterEgo = AlterEgo(
      name: name,
      missionStatement: missionStatement,
      values: values,
      desiredAttributes: desiredAttributes ?? state.valueOrNull?.desiredAttributes ?? const {},
      updatedAt: DateTime.now(),
    );
    final result = await ref.read(identityRepositoryProvider).saveAlterEgo(alterEgo);
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }
}

final alterEgoProvider = AsyncNotifierProvider<AlterEgoNotifier, AlterEgo?>(
  AlterEgoNotifier.new,
);

class NonNegotiableListNotifier extends AsyncNotifier<List<NonNegotiable>> {
  @override
  Future<List<NonNegotiable>> build() async {
    final result = await ref.read(identityRepositoryProvider).getActiveNonNegotiables();
    return result.when(success: (list) => list, failure: (f) => throw f);
  }

  Future<void> create({
    required String title,
    required String category,
    String description = '',
  }) async {
    final result = await ref.read(createNonNegotiableProvider).call(
          title: title,
          category: category,
          description: description,
        );
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }

  Future<void> logViolation(String nonNegotiableId, {String note = ''}) async {
    final result = await ref
        .read(logNonNegotiableViolationProvider)
        .call(nonNegotiableId, note: note);
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }
}

final nonNegotiableListProvider =
    AsyncNotifierProvider<NonNegotiableListNotifier, List<NonNegotiable>>(
  NonNegotiableListNotifier.new,
);

final streakForNonNegotiableProvider =
    FutureProvider.family<int?, NonNegotiable>((ref, nonNegotiable) async {
  final result = await ref
      .read(identityRepositoryProvider)
      .getCurrentStreakDays(nonNegotiable.id, nonNegotiable.createdAt);
  return result.when(success: (days) => days, failure: (f) => throw f);
});

class LatestIdentitySnapshotNotifier extends AsyncNotifier<IdentitySnapshot?> {
  @override
  Future<IdentitySnapshot?> build() async {
    final result = await ref.read(identityRepositoryProvider).getLatestIdentitySnapshot();
    return result.when(success: (snapshot) => snapshot, failure: (f) => throw f);
  }

  Future<void> recordNow() async {
    final result = await ref
        .read(recordIdentitySnapshotProvider)
        .call(trigger: IdentitySnapshotTrigger.manualCheckpoint);
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }
}

final latestIdentitySnapshotProvider =
    AsyncNotifierProvider<LatestIdentitySnapshotNotifier, IdentitySnapshot?>(
  LatestIdentitySnapshotNotifier.new,
);

final identityMomentumProvider = FutureProvider<IdentityMomentum?>((ref) async {
  await ref.watch(latestIdentitySnapshotProvider.future);
  final result = await ref.read(computeIdentityMomentumProvider).call();
  return result.when(success: (momentum) => momentum, failure: (f) => throw f);
});

final identityGapProvider = FutureProvider<Map<String, double>?>((ref) async {
  await ref.watch(latestIdentitySnapshotProvider.future);
  await ref.watch(alterEgoProvider.future);
  final result = await ref.read(computeIdentityGapProvider).call();
  return result.when(success: (gap) => gap, failure: (f) => throw f);
});
