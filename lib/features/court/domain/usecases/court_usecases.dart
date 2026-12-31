import '../../../../core/error/result.dart';
import '../entities/court_entities.dart';
import '../repositories/court_repository.dart';

class GetAllCourtCases {
  const GetAllCourtCases(this._repository);

  final CourtRepository _repository;

  Future<Result<List<CourtCase>>> call() => _repository.getAllCases();
}

class CreateCourtCase {
  const CreateCourtCase(this._repository);

  final CourtRepository _repository;

  Future<Result<CourtCase>> call(String claim) => _repository.createCase(claim);
}

class SubmitCourtEvidence {
  const SubmitCourtEvidence(this._repository);

  final CourtRepository _repository;

  Future<Result<CourtEvidence>> call({
    required String caseId,
    required EvidenceSide side,
    required String description,
  }) {
    return _repository.addEvidence(caseId: caseId, side: side, description: description);
  }
}

// The Tier 3 resolution use case previously here (ResolveCourtCaseWithTier3)
// has been superseded by ResolveCourtCase (resolve_court_case.dart), which
// implements the real Tier 1 -> Tier 3 waterfall and calls CourtVerdictEngine
// directly for its Tier 3 fallback path -- keeping one single resolution
// code path rather than two that could silently drift apart.
