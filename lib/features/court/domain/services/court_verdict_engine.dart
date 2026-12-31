import '../../../../core/constants/app_constants.dart';
import '../entities/court_entities.dart';

/// Internal Court's Tier 3 (Deterministic) behavior -- AI System Spec §2.2.
/// Pure function over already-loaded evidence, no LLM, no network. This is
/// the actual, concrete ratio math the spec defined, not a placeholder for
/// "call an AI here later" -- Tier 3 is a complete, real implementation of
/// this agent, per Decision 12.
class CourtVerdictEngine {
  const CourtVerdictEngine();

  CourtVerdictResult computeVerdict(List<CourtEvidence> evidence) {
    final forCount = evidence.where((e) => e.side == EvidenceSide.forClaim).length;
    final againstCount = evidence.where((e) => e.side == EvidenceSide.againstClaim).length;

    if (forCount == 0 && againstCount == 0) {
      return const CourtVerdictResult(
        verdict: CourtVerdict.inconclusive,
        confidence: 0.0,
      );
    }

    // ratio = weighted(Against) / weighted(For). A zero `forCount` is
    // treated as a very large ratio (evidence entirely against the claim)
    // rather than a division error.
    final ratio = forCount == 0 ? double.infinity : againstCount / forCount;

    final CourtVerdict verdict;
    if (ratio < AppConstants.courtRatioProvenUpperBound) {
      verdict = CourtVerdict.proven;
    } else if (ratio < AppConstants.courtRatioInconclusiveUpperBound) {
      verdict = CourtVerdict.inconclusive;
    } else if (ratio < AppConstants.courtRatioNotProvenUpperBound) {
      verdict = CourtVerdict.notProven;
    } else {
      verdict = CourtVerdict.notSupported;
    }

    final confidence = _computeConfidence(ratio: ratio, totalEvidence: forCount + againstCount);

    return CourtVerdictResult(verdict: verdict, confidence: confidence);
  }

  /// Confidence scales with total evidence volume and with how far the
  /// ratio sits from the nearest threshold boundary -- a ratio right at a
  /// boundary (e.g. exactly 1.3) yields deliberately low confidence rather
  /// than a falsely crisp verdict, per AI System Spec §2.2.
  double _computeConfidence({required double ratio, required int totalEvidence}) {
    final volumeFactor = (totalEvidence / 10).clamp(0.0, 1.0);

    final boundaries = [
      AppConstants.courtRatioProvenUpperBound,
      AppConstants.courtRatioInconclusiveUpperBound,
      AppConstants.courtRatioNotProvenUpperBound,
    ];

    var nearestDistance = double.infinity;
    for (final boundary in boundaries) {
      final distance = ratio.isInfinite ? nearestDistance : (ratio - boundary).abs();
      if (distance < nearestDistance) {
        nearestDistance = distance;
      }
    }
    final distanceFactor = ratio.isInfinite ? 1.0 : (nearestDistance / 1.0).clamp(0.0, 1.0);

    return ((volumeFactor * 0.5) + (distanceFactor * 0.5)).clamp(0.0, 1.0);
  }
}

class CourtVerdictResult {
  const CourtVerdictResult({required this.verdict, required this.confidence});

  final CourtVerdict verdict;
  final double confidence;
}
