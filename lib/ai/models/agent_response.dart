/// The tier-agnostic Agent Response contract -- AI System Specification
/// §13: Observation -> Evidence -> Analysis -> Confidence -> Recommendation,
/// with every Evidence item carrying a structured sourceId/sourceType
/// rather than being freeform prose. This is what makes the Grounding
/// Verifier (services/grounding/) a deterministic existence-check instead
/// of an NLP problem.
enum GenerationTier { gemini, localLlama, deterministic }

enum EvidenceSourceType { courtEvidence, event, mission, nonNegotiable }

class AgentEvidence {
  const AgentEvidence({
    required this.sourceId,
    required this.sourceType,
    required this.description,
  });

  final String sourceId;
  final EvidenceSourceType sourceType;
  final String description;

  factory AgentEvidence.fromJson(Map<String, dynamic> json) {
    return AgentEvidence(
      sourceId: json['sourceId'] as String,
      sourceType: EvidenceSourceType.values.firstWhere(
        (t) => t.name == json['sourceType'],
        orElse: () => EvidenceSourceType.courtEvidence,
      ),
      description: json['description'] as String,
    );
  }
}

class AgentResponse {
  const AgentResponse({
    required this.observation,
    required this.evidence,
    required this.analysis,
    required this.confidence,
    required this.recommendation,
    required this.generationTier,
  });

  final String observation;
  final List<AgentEvidence> evidence;
  final String analysis;

  /// 0.0 - 1.0. For Tier 1/2, this is capped by the Grounding Verifier's
  /// evidence-resolution rate (AI System Spec §16) before this object is
  /// ever constructed -- it is never the model's raw self-report by the
  /// time it reaches here.
  final double confidence;
  final String recommendation;
  final GenerationTier generationTier;

  AgentResponse copyWith({
    List<AgentEvidence>? evidence,
    double? confidence,
  }) {
    return AgentResponse(
      observation: observation,
      evidence: evidence ?? this.evidence,
      analysis: analysis,
      confidence: confidence ?? this.confidence,
      recommendation: recommendation,
      generationTier: generationTier,
    );
  }
}
