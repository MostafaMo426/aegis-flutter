/// Domain entities for Internal Court. CourtEvidence deliberately has no
/// sourceEventId/sourceMemoryId/sourceAppSessionId links yet (Decision 4) --
/// those matter for cross-referencing evidence against Events/Memories,
/// which don't exist as separate entities in this MVP slice. CourtCase's
/// generationTier field (Database Model Spec) records which tier actually
/// produced a resolved verdict -- Gemini (Tier 1) or the deterministic
/// evidence-ratio engine (Tier 3) -- for the transparency the AI System
/// Specification requires (§19: surfaced to the user wherever the output
/// appears, a trust mechanism, not a debug field).
library features.court.domain.entities;

enum CourtVerdict { proven, notProven, inconclusive, notSupported }

enum EvidenceSide { forClaim, againstClaim }

enum CourtGenerationTier { gemini, deterministic }

class CourtEvidence {
  const CourtEvidence({
    required this.id,
    required this.caseId,
    required this.side,
    required this.description,
  });

  final String id;
  final String caseId;
  final EvidenceSide side;
  final String description;
}

class CourtCase {
  const CourtCase({
    required this.id,
    required this.claim,
    required this.createdAt,
    this.verdict,
    this.confidence,
    this.resolvedAt,
    this.generationTier,
    this.analysis,
  });

  final String id;
  final String claim;
  final CourtVerdict? verdict;
  final double? confidence;
  final DateTime createdAt;
  final DateTime? resolvedAt;
  final CourtGenerationTier? generationTier;

  /// Only ever populated by Tier 1 (Gemini) -- Tier 3's Analysis is
  /// implicitly "the ratio math," which the confidence number and verdict
  /// already convey; there's no separate narrative to store for it.
  final String? analysis;

  bool get isResolved => verdict != null;

  CourtCase copyWith({
    CourtVerdict? verdict,
    double? confidence,
    DateTime? resolvedAt,
    CourtGenerationTier? generationTier,
    String? analysis,
  }) {
    return CourtCase(
      id: id,
      claim: claim,
      createdAt: createdAt,
      verdict: verdict ?? this.verdict,
      confidence: confidence ?? this.confidence,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      generationTier: generationTier ?? this.generationTier,
      analysis: analysis ?? this.analysis,
    );
  }
}
