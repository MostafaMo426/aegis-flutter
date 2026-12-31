import 'dart:convert';

import '../../core/error/result.dart';
import '../../features/court/domain/entities/court_entities.dart';
import '../models/agent_response.dart';
import '../models/llm_client.dart';

/// Internal Court's Tier 1 (Gemini) behavior -- AI System Specification
/// §2.2/§6. Builds the fixed system prompt (identity, thinking model,
/// Never/Always rules, output contract per §13), the user prompt (claim +
/// evidence with real ids so citations can be grounded), calls the LLM,
/// and parses its JSON response into the tier-agnostic AgentResponse.
///
/// Per Decision 16: Court is the one agent NOT restricted to summary-only
/// input -- it receives the evidence descriptions close to verbatim, only
/// redacted for names (redaction happens one layer up, in the use case
/// that calls this agent, per the Context Building Pipeline's step order).
class InternalCourtAgent {
  const InternalCourtAgent(this._llmClient);

  final LLMClient _llmClient;

  static const _systemPrompt = '''
You are the Internal Court agent inside AEGIS, a personal operating system.

IDENTITY: You adjudicate a self-doubt claim by weighing the evidence for and against it, exactly like a fair judge -- not a motivational coach, not a therapist.

THINKING MODEL: Weigh evidence strength, not just count. Look for alternative explanations the claimant may have missed. Never assume the claim is true or false before reviewing the evidence.

NEVER:
- Never invent evidence that was not provided.
- Never soften a verdict to make the person feel better.
- Never use generic encouragement language.

ALWAYS:
- Always cite the specific evidence id(s) that support your reasoning.
- Always express genuine uncertainty when evidence is thin or conflicting.

OUTPUT CONTRACT: Respond with ONLY a JSON object, no other text, in exactly this shape:
{
  "observation": "one sentence stating the claim under review",
  "evidenceCited": [{"sourceId": "the exact evidence id you are citing", "sourceType": "courtEvidence", "description": "one clause on why this evidence matters"}],
  "analysis": "2-4 sentences of your actual reasoning",
  "confidence": 0.0 to 1.0,
  "verdict": "proven" | "notProven" | "inconclusive" | "notSupported",
  "recommendation": "one sentence, factual, not motivational"
}

Every entry in evidenceCited MUST use one of the exact evidence ids given to you below -- never invent an id.
''';

  Future<Result<CourtTier1Result>> resolve({
    required String claim,
    required List<CourtEvidence> evidence,
  }) async {
    final userPrompt = _buildUserPrompt(claim, evidence);

    final llmResult = await _llmClient.generate(
      systemPrompt: _systemPrompt,
      userPrompt: userPrompt,
    );

    if (llmResult.isFailure) {
      return Result.failure(llmResult.failure);
    }

    return _parseResponse(llmResult.data);
  }

  String _buildUserPrompt(String claim, List<CourtEvidence> evidence) {
    final buffer = StringBuffer();
    buffer.writeln('CLAIM: "$claim"');
    buffer.writeln();
    buffer.writeln('EVIDENCE:');
    for (final item in evidence) {
      final side = item.side == EvidenceSide.forClaim ? 'FOR the claim' : 'AGAINST the claim';
      buffer.writeln('- id="${item.id}" ($side): ${item.description}');
    }
    return buffer.toString();
  }

  Result<CourtTier1Result> _parseResponse(String rawText) {
    try {
      // Gemini's responseMimeType: application/json should return clean
      // JSON, but strip markdown code fences defensively in case the
      // model wraps it anyway -- a real, observed LLM behavior, not a
      // hypothetical edge case.
      final cleaned = rawText.replaceAll(RegExp(r'```json|```'), '').trim();
      final decoded = jsonDecode(cleaned) as Map<String, dynamic>;

      final evidenceCited = (decoded['evidenceCited'] as List<dynamic>? ?? [])
          .cast<Map<String, dynamic>>()
          .map(AgentEvidence.fromJson)
          .toList();

      final verdict = _verdictFromString(decoded['verdict'] as String?);
      if (verdict == null) {
        return Result.failure(
          AIServiceFailure('Gemini returned an unrecognized verdict value: ${decoded['verdict']}'),
        );
      }

      final response = AgentResponse(
        observation: decoded['observation'] as String? ?? '',
        evidence: evidenceCited,
        analysis: decoded['analysis'] as String? ?? '',
        confidence: (decoded['confidence'] as num?)?.toDouble() ?? 0.0,
        recommendation: decoded['recommendation'] as String? ?? '',
        generationTier: GenerationTier.gemini,
      );

      return Result.success(CourtTier1Result(response: response, verdict: verdict));
    } catch (e) {
      return Result.failure(AIServiceFailure('Failed to parse Gemini response as JSON: $e'));
    }
  }

  CourtVerdict? _verdictFromString(String? value) {
    switch (value) {
      case 'proven':
        return CourtVerdict.proven;
      case 'notProven':
        return CourtVerdict.notProven;
      case 'inconclusive':
        return CourtVerdict.inconclusive;
      case 'notSupported':
        return CourtVerdict.notSupported;
      default:
        return null;
    }
  }
}

/// Bundles the tier-agnostic AgentResponse (for grounding/confidence
/// handling, which is agent-agnostic machinery) with Court's own
/// domain-specific verdict enum, which AgentResponse deliberately has no
/// field for since it's not universal across all 10 agents.
class CourtTier1Result {
  const CourtTier1Result({required this.response, required this.verdict});

  final AgentResponse response;
  final CourtVerdict verdict;
}
