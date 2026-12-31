import '../../../../ai/agents/internal_court_agent.dart';
import '../../../../ai/models/agent_response.dart';
import '../../../../core/error/result.dart';
import '../../../../core/events/domain_event_bus.dart';
import '../../../../services/grounding/grounding_verifier.dart';
import '../../../../services/privacy/redaction_service.dart';
import '../services/court_verdict_engine.dart';
import '../entities/court_entities.dart';
import '../repositories/court_repository.dart';

/// The real tier-waterfall orchestration for Internal Court -- AI System
/// Specification §6/§17/§20. Tries Tier 1 (Gemini) first if configured and
/// reachable; on any failure (network, service error, or a grounding
/// rejection with zero resolvable evidence) falls through to Tier 3, which
/// cannot fail in the same way. This is the single use case that actually
/// implements Decision 12's "AI is never a hard dependency" guarantee for
/// this agent.
class ResolveCourtCase {
  const ResolveCourtCase({
    required CourtRepository repository,
    required CourtVerdictEngine tier3Engine,
    required DomainEventBus eventBus,
    required RedactionService redactionService,
    required GroundingVerifier groundingVerifier,
    InternalCourtAgent? tier1Agent,
  })  : _repository = repository,
        _tier3Engine = tier3Engine,
        _eventBus = eventBus,
        _redactionService = redactionService,
        _groundingVerifier = groundingVerifier,
        _tier1Agent = tier1Agent;

  final CourtRepository _repository;
  final CourtVerdictEngine _tier3Engine;
  final DomainEventBus _eventBus;
  final RedactionService _redactionService;
  final GroundingVerifier _groundingVerifier;

  /// Null when Tier 1 isn't configured (no API key) -- the waterfall goes
  /// straight to Tier 3 in that case, never treating a missing key as an
  /// error state.
  final InternalCourtAgent? _tier1Agent;

  Future<Result<CourtCase>> call(String caseId) async {
    final claimResult = await _repository.getCaseById(caseId);
    if (claimResult.isFailure) {
      return Result.failure(claimResult.failure);
    }

    final evidenceResult = await _repository.getEvidenceForCase(caseId);
    if (evidenceResult.isFailure) {
      return Result.failure(evidenceResult.failure);
    }
    final evidence = evidenceResult.data;

    if (_tier1Agent != null) {
      final tier1Result = await _attemptTier1(claimResult.data.claim, evidence);
      if (tier1Result != null) {
        return _persistAndPublish(
          caseId: caseId,
          verdict: tier1Result.verdict,
          confidence: tier1Result.response.confidence,
          generationTier: CourtGenerationTier.gemini,
          analysis: tier1Result.response.analysis,
        );
      }
      // Tier 1 failed or was rejected by grounding -- fall through to
      // Tier 3 below rather than returning an error to the user.
    }

    final tier3Result = _tier3Engine.computeVerdict(evidence);
    return _persistAndPublish(
      caseId: caseId,
      verdict: tier3Result.verdict,
      confidence: tier3Result.confidence,
      generationTier: CourtGenerationTier.deterministic,
      analysis: null,
    );
  }

  /// Returns null on any failure -- network, service, or grounding
  /// rejection -- signaling the caller to fall through to Tier 3, rather
  /// than throwing or returning a Result the caller has to unwrap twice.
  Future<CourtTier1Result?> _attemptTier1(
    String claim,
    List<CourtEvidence> evidence,
  ) async {
    final redactedClaimResult = await _redactionService.redact(claim);
    if (redactedClaimResult.isFailure) return null;

    final redactedEvidence = <CourtEvidence>[];
    for (final item in evidence) {
      final redactedDescription = await _redactionService.redact(item.description);
      if (redactedDescription.isFailure) return null;
      redactedEvidence.add(
        CourtEvidence(
          id: item.id,
          caseId: item.caseId,
          side: item.side,
          description: redactedDescription.data,
        ),
      );
    }

    final agentResult = await _tier1Agent!.resolve(
      claim: redactedClaimResult.data,
      evidence: redactedEvidence,
    );

    if (agentResult.isFailure) return null;

    final includedIds = evidence.map((e) => e.id).toSet();
    final grounding = _groundingVerifier.verify(
      agentResult.data.response,
      includedSourceIds: includedIds,
    );

    if (grounding.shouldRejectEntirely) return null;

    // Rehydrate the analysis text (real names restored) before it's ever
    // persisted or shown -- redaction only protects what leaves the
    // device, per Decision 5/8's operative rule in the AI System Spec.
    final rehydratedAnalysis = await _redactionService.rehydrate(grounding.response.analysis);
    final finalAnalysisText =
        rehydratedAnalysis.isSuccess ? rehydratedAnalysis.data : grounding.response.analysis;

    final finalResponse = AgentResponse(
      observation: grounding.response.observation,
      evidence: grounding.response.evidence,
      analysis: finalAnalysisText,
      confidence: grounding.response.confidence,
      recommendation: grounding.response.recommendation,
      generationTier: grounding.response.generationTier,
    );

    return CourtTier1Result(response: finalResponse, verdict: agentResult.data.verdict);
  }

  Future<Result<CourtCase>> _persistAndPublish({
    required String caseId,
    required CourtVerdict verdict,
    required double confidence,
    required CourtGenerationTier generationTier,
    String? analysis,
  }) async {
    final result = await _repository.resolveCase(
      caseId: caseId,
      verdict: verdict,
      confidence: confidence,
      generationTier: generationTier,
      analysis: analysis,
    );

    if (result.isSuccess) {
      _eventBus.publish(CourtCaseResolvedEvent(caseId));
    }

    return result;
  }
}
