import '../../ai/models/agent_response.dart';

/// Real implementation of the Grounding Verifier -- AI System Specification
/// §15/§16 and the AI Implementation Plan's §5. For every Evidence item in
/// an agent's response, checks that its sourceId resolves to a record that
/// was **actually included in this specific call's context** -- not merely
/// "does a record with this id exist anywhere in the database." This is
/// the call-scoped distinction the Implementation Plan flagged as easy to
/// get subtly wrong.
class GroundingVerifier {
  const GroundingVerifier();

  /// [includedSourceIds] is the exact set of CourtEvidence ids that were
  /// placed into this call's prompt context -- supplied by the caller,
  /// never re-derived here, so this check can never accidentally validate
  /// against the user's broader history instead of what the model was
  /// actually given.
  GroundingResult verify(AgentResponse response, {required Set<String> includedSourceIds}) {
    if (response.evidence.isEmpty) {
      return GroundingResult(
        response: response.copyWith(confidence: 0.0),
        allEvidenceResolved: false,
        resolvedCount: 0,
        totalCount: 0,
      );
    }

    final resolved = response.evidence
        .where((e) => includedSourceIds.contains(e.sourceId))
        .toList();

    final resolutionRate = resolved.length / response.evidence.length;

    // AI System Spec §16: confidence is capped by the resolution rate,
    // never trusted at the model's raw self-report.
    final cappedConfidence = (response.confidence * resolutionRate).clamp(0.0, 1.0);

    return GroundingResult(
      response: response.copyWith(evidence: resolved, confidence: cappedConfidence),
      allEvidenceResolved: resolved.length == response.evidence.length,
      resolvedCount: resolved.length,
      totalCount: response.evidence.length,
    );
  }
}

class GroundingResult {
  const GroundingResult({
    required this.response,
    required this.allEvidenceResolved,
    required this.resolvedCount,
    required this.totalCount,
  });

  /// The response with unresolved Evidence stripped and confidence capped.
  final AgentResponse response;
  final bool allEvidenceResolved;
  final int resolvedCount;
  final int totalCount;

  /// Per AI System Spec §15: if stripping removes the entire evidentiary
  /// basis, the whole response should be rejected -- falling back to
  /// Tier 3 -- rather than shown with zero evidence behind it.
  bool get shouldRejectEntirely => resolvedCount == 0 && totalCount > 0;
}
