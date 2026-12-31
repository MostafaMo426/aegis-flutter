import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/error/result.dart';
import '../models/llm_client.dart';

/// Real HTTP integration against Google's Gemini REST API
/// (generativelanguage.googleapis.com) -- Tier 1 per Decision 12. Uses the
/// actual `generateContent` endpoint shape: `systemInstruction` for the
/// agent's fixed persona/rules, `contents` for the user turn. No SDK
/// dependency is used since the REST surface is small enough that a
/// hand-rolled client keeps the dependency footprint minimal, consistent
/// with Android Platform Spec §10's "minimal-dependency standard" for
/// anything that touches network/sensitive data paths.
class GeminiClient implements LLMClient {
  GeminiClient({required String apiKey, http.Client? httpClient})
      : _apiKey = apiKey,
        _httpClient = httpClient ?? http.Client();

  final String _apiKey;
  final http.Client _httpClient;

  static const _model = 'gemini-1.5-flash';
  static const _baseUrl = 'https://generativelanguage.googleapis.com/v1beta/models';

  @override
  Future<Result<String>> generate({
    required String systemPrompt,
    required String userPrompt,
  }) async {
    if (_apiKey.trim().isEmpty) {
      return Result.failure(const AIServiceFailure('No Gemini API key configured.'));
    }

    final uri = Uri.parse('$_baseUrl/$_model:generateContent?key=$_apiKey');

    final body = jsonEncode({
      'systemInstruction': {
        'parts': [
          {'text': systemPrompt},
        ],
      },
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': userPrompt},
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.3,
        'responseMimeType': 'application/json',
      },
    });

    try {
      final response = await _httpClient
          .post(uri, headers: {'Content-Type': 'application/json'}, body: body)
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 429) {
        return Result.failure(const AIServiceFailure('Gemini rate limit exceeded.'));
      }
      if (response.statusCode >= 500) {
        return Result.failure(
          AIServiceFailure('Gemini server error (${response.statusCode}).'),
        );
      }
      if (response.statusCode != 200) {
        return Result.failure(
          AIServiceFailure('Gemini request failed (${response.statusCode}): ${response.body}'),
        );
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = decoded['candidates'] as List<dynamic>?;
      if (candidates == null || candidates.isEmpty) {
        return Result.failure(const AIServiceFailure('Gemini returned no candidates.'));
      }

      final content = candidates.first as Map<String, dynamic>;
      final parts = (content['content'] as Map<String, dynamic>)['parts'] as List<dynamic>;
      final text = (parts.first as Map<String, dynamic>)['text'] as String;

      return Result.success(text);
    } on http.ClientException catch (e) {
      return Result.failure(NetworkFailure('Network error calling Gemini: ${e.message}'));
    } catch (e) {
      return Result.failure(AIServiceFailure('Unexpected Gemini client error: $e'));
    }
  }
}
