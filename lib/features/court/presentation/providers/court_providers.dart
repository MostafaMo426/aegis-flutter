import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../../ai/agents/internal_court_agent.dart';
import '../../../../ai/models/api_key_store.dart';
import '../../../../ai/orchestrator/gemini_client.dart';
import '../../../../core/events/event_bus_provider.dart';
import '../../../../core/providers/isar_provider.dart';
import '../../../../services/grounding/grounding_verifier.dart';
import '../../../../services/privacy/entity_alias_store.dart';
import '../../../../services/privacy/redaction_service.dart';
import '../../domain/services/court_verdict_engine.dart';
import '../../data/repositories/isar_court_repository.dart';
import '../../domain/entities/court_entities.dart';
import '../../domain/repositories/court_repository.dart';
import '../../domain/usecases/court_usecases.dart';
import '../../domain/usecases/resolve_court_case.dart';

final courtRepositoryProvider = Provider<CourtRepository>((ref) {
  return IsarCourtRepository(ref.watch(isarProvider));
});

final courtVerdictEngineProvider = Provider<CourtVerdictEngine>((ref) {
  return const CourtVerdictEngine();
});

final apiKeyStoreProvider = Provider<ApiKeyStore>((ref) {
  return const ApiKeyStore();
});

final entityAliasStoreProvider = Provider<EntityAliasStore>((ref) {
  return EntityAliasStore(ref.watch(isarProvider));
});

final redactionServiceProvider = Provider<RedactionService>((ref) {
  return RedactionService(ref.watch(entityAliasStoreProvider));
});

final groundingVerifierProvider = Provider<GroundingVerifier>((ref) {
  return const GroundingVerifier();
});

/// Whether Tier 1 is actually configured -- read fresh (not cached across
/// app lifetime) since the user can add/remove the API key from Settings
/// at any time. AsyncNotifier-free FutureProvider since this is a simple,
/// cheap secure-storage read, not something needing manual invalidation
/// logic beyond ref.invalidate after a Settings change.
final geminiConfiguredProvider = FutureProvider<bool>((ref) async {
  return ref.watch(apiKeyStoreProvider).hasGeminiApiKey();
});

final getAllCourtCasesProvider = Provider<GetAllCourtCases>((ref) {
  return GetAllCourtCases(ref.watch(courtRepositoryProvider));
});

final createCourtCaseProvider = Provider<CreateCourtCase>((ref) {
  return CreateCourtCase(ref.watch(courtRepositoryProvider));
});

final submitCourtEvidenceProvider = Provider<SubmitCourtEvidence>((ref) {
  return SubmitCourtEvidence(ref.watch(courtRepositoryProvider));
});

/// Real tier-waterfall resolution. Constructing InternalCourtAgent (and
/// therefore attempting Tier 1) is conditional on an API key actually
/// being present -- resolved fresh via a one-off secure-storage read here,
/// since this provider itself is synchronous and the key check is async;
/// the ResolveCourtCase use case receives a nullable agent and treats a
/// null agent as "go straight to Tier 3," per Decision 12.
final resolveCourtCaseProvider = FutureProvider.autoDispose<ResolveCourtCase>((ref) async {
  final apiKey = await ref.watch(apiKeyStoreProvider).getGeminiApiKey();
  final tier1Agent = (apiKey != null && apiKey.trim().isNotEmpty)
      ? InternalCourtAgent(GeminiClient(apiKey: apiKey, httpClient: http.Client()))
      : null;

  return ResolveCourtCase(
    repository: ref.watch(courtRepositoryProvider),
    tier3Engine: ref.watch(courtVerdictEngineProvider),
    eventBus: ref.watch(domainEventBusProvider),
    redactionService: ref.watch(redactionServiceProvider),
    groundingVerifier: ref.watch(groundingVerifierProvider),
    tier1Agent: tier1Agent,
  );
});

class CourtCaseListNotifier extends AsyncNotifier<List<CourtCase>> {
  @override
  Future<List<CourtCase>> build() async {
    final result = await ref.read(getAllCourtCasesProvider).call();
    return result.when(success: (cases) => cases, failure: (f) => throw f);
  }

  Future<CourtCase> createCase(String claim) async {
    final result = await ref.read(createCourtCaseProvider).call(claim);
    return result.when(
      success: (courtCase) {
        ref.invalidateSelf();
        return courtCase;
      },
      failure: (f) => throw f,
    );
  }

  Future<void> resolve(String caseId) async {
    final useCase = await ref.read(resolveCourtCaseProvider.future);
    final result = await useCase.call(caseId);
    result.when(success: (_) => ref.invalidateSelf(), failure: (f) => throw f);
  }
}

final courtCaseListProvider = AsyncNotifierProvider<CourtCaseListNotifier, List<CourtCase>>(
  CourtCaseListNotifier.new,
);

final evidenceForCaseProvider =
    FutureProvider.family<List<CourtEvidence>, String>((ref, caseId) async {
  final result = await ref.read(courtRepositoryProvider).getEvidenceForCase(caseId);
  return result.when(success: (evidence) => evidence, failure: (f) => throw f);
});
