import 'package:isar/isar.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/court_entities.dart';
import '../../domain/repositories/court_repository.dart';
import '../models/court_case_model.dart';

const _uuid = Uuid();

class IsarCourtRepository implements CourtRepository {
  const IsarCourtRepository(this._isar);

  final Isar _isar;

  @override
  Future<Result<List<CourtCase>>> getAllCases() async {
    try {
      final models = await _isar.courtCaseModels.where().sortByCreatedAtDesc().findAll();
      return Result.success(models.map(CourtCaseMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load court cases: $e'));
    }
  }

  @override
  Future<Result<CourtCase>> getCaseById(String id) async {
    try {
      final model = await _isar.courtCaseModels.filter().uuidEqualTo(id).findFirst();
      if (model == null) {
        return Result.failure(NotFoundFailure('CourtCase $id not found.'));
      }
      return Result.success(CourtCaseMapper.toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load court case: $e'));
    }
  }

  @override
  Future<Result<CourtCase>> createCase(String claim) async {
    final trimmed = claim.trim();
    if (trimmed.isEmpty) {
      return Result.failure(const ValidationFailure('A claim cannot be empty.'));
    }
    try {
      final courtCase = CourtCase(id: _uuid.v4(), claim: trimmed, createdAt: DateTime.now());
      final model = CourtCaseMapper.toModel(courtCase);
      await _isar.writeTxn(() => _isar.courtCaseModels.put(model));
      return Result.success(courtCase);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to create court case: $e'));
    }
  }

  @override
  Future<Result<CourtEvidence>> addEvidence({
    required String caseId,
    required EvidenceSide side,
    required String description,
  }) async {
    final trimmed = description.trim();
    if (trimmed.isEmpty) {
      return Result.failure(const ValidationFailure('Evidence description cannot be empty.'));
    }
    try {
      final evidence = CourtEvidence(
        id: _uuid.v4(),
        caseId: caseId,
        side: side,
        description: trimmed,
      );
      final model = CourtEvidenceMapper.toModel(evidence);
      await _isar.writeTxn(() => _isar.courtEvidenceModels.put(model));
      return Result.success(evidence);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to add evidence: $e'));
    }
  }

  @override
  Future<Result<List<CourtEvidence>>> getEvidenceForCase(String caseId) async {
    try {
      final models =
          await _isar.courtEvidenceModels.filter().caseUuidEqualTo(caseId).findAll();
      return Result.success(models.map(CourtEvidenceMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load evidence: $e'));
    }
  }

  @override
  Future<Result<CourtCase>> resolveCase({
    required String caseId,
    required CourtVerdict verdict,
    required double confidence,
    required CourtGenerationTier generationTier,
    String? analysis,
  }) async {
    try {
      final existing = await _isar.courtCaseModels.filter().uuidEqualTo(caseId).findFirst();
      if (existing == null) {
        return Result.failure(NotFoundFailure('CourtCase $caseId not found.'));
      }
      final entity = CourtCaseMapper.toEntity(existing).copyWith(
        verdict: verdict,
        confidence: confidence,
        resolvedAt: DateTime.now(),
        generationTier: generationTier,
        analysis: analysis,
      );
      final model = CourtCaseMapper.toModel(entity, existingIsarId: existing.isarId);
      await _isar.writeTxn(() => _isar.courtCaseModels.put(model));
      return Result.success(entity);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to resolve court case: $e'));
    }
  }
}
