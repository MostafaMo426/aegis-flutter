import '../../core/error/result.dart';

/// Tier-agnostic contract -- AI System Specification §7: GeminiClient and
/// (in a later slice) LocalServerLlamaClient/OnDeviceLlamaClient all
/// implement this same interface, differing only in transport and config,
/// never in how prompts are built or responses parsed.
abstract interface class LLMClient {
  /// [systemPrompt] and [userPrompt] are passed separately since some
  /// providers (Gemini included) treat them as distinct roles rather than
  /// one concatenated string. Returns the raw text response -- parsing
  /// that into an AgentResponse is the caller's job (ai/orchestrator/),
  /// not this client's.
  Future<Result<String>> generate({
    required String systemPrompt,
    required String userPrompt,
  });
}
