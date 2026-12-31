import '../../../../core/error/result.dart';
import '../entities/court_entities.dart';

abstract interface class CourtRepository {
  Future<Result<List<CourtCase>>> getAllCases();

  Future<Result<CourtCase>> getCaseById(String id);

  Future<Result<CourtCase>> createCase(String claim);

  Future<Result<CourtEvidence>> addEvidence({
    required String caseId,
    required EvidenceSide side,
    required String description,
  });

  Future<Result<List<CourtEvidence>>> getEvidenceForCase(String caseId);

  Future<Result<CourtCase>> resolveCase({
    required String caseId,
    required CourtVerdict verdict,
    required double confidence,
    required CourtGenerationTier generationTier,
    String? analysis,
  });
}
