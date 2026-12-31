import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:collection/collection.dart';

import '../../../../core/theme/aegis_colors.dart';
import '../../../../shared/widgets/court_verdict_presentation.dart';
import '../../../../shared/widgets/list_row.dart';
import '../../domain/entities/court_entities.dart';
import '../providers/court_providers.dart';

class CourtCaseDetailScreen extends ConsumerStatefulWidget {
  const CourtCaseDetailScreen({required this.caseId, super.key});

  final String caseId;

  @override
  ConsumerState<CourtCaseDetailScreen> createState() => _CourtCaseDetailScreenState();
}

class _CourtCaseDetailScreenState extends ConsumerState<CourtCaseDetailScreen> {
  final _evidenceController = TextEditingController();
  EvidenceSide _selectedSide = EvidenceSide.forClaim;
  bool _resolving = false;

  @override
  void dispose() {
    _evidenceController.dispose();
    super.dispose();
  }

  Future<void> _addEvidence() async {
    final description = _evidenceController.text.trim();
    if (description.isEmpty) return;

    await ref.read(submitCourtEvidenceProvider).call(
          caseId: widget.caseId,
          side: _selectedSide,
          description: description,
        );
    _evidenceController.clear();
    ref.invalidate(evidenceForCaseProvider(widget.caseId));
    setState(() {});
  }

  Future<void> _resolve() async {
    setState(() => _resolving = true);
    try {
      await ref.read(courtCaseListProvider.notifier).resolve(widget.caseId);
    } finally {
      if (mounted) setState(() => _resolving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final casesAsync = ref.watch(courtCaseListProvider);
    final evidenceAsync = ref.watch(evidenceForCaseProvider(widget.caseId));

    return Scaffold(
      appBar: AppBar(title: const Text('Court Case')),
      body: casesAsync.when(
        data: (cases) {
          final courtCase = cases.where((c) => c.id == widget.caseId).firstOrNull;
          if (courtCase == null) {
            return const Center(child: Text('Case not found.'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                '"${courtCase.claim}"',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 16),
              if (courtCase.isResolved) _buildVerdictCard(courtCase),
              const SizedBox(height: 20),
              const SectionHeader('Evidence'),
              evidenceAsync.when(
                data: (evidenceList) {
                  if (evidenceList.isEmpty) {
                    return const EmptyState(message: 'No evidence submitted yet.');
                  }
                  final forEvidence = evidenceList.where((e) => e.side == EvidenceSide.forClaim);
                  final againstEvidence =
                      evidenceList.where((e) => e.side == EvidenceSide.againstClaim);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('For the claim (${forEvidence.length})',
                          style: const TextStyle(color: AegisColors.textSecondary, fontSize: 12)),
                      const SizedBox(height: 6),
                      for (final e in forEvidence) ListRow(title: e.description),
                      const SizedBox(height: 14),
                      Text('Against the claim (${againstEvidence.length})',
                          style: const TextStyle(color: AegisColors.textSecondary, fontSize: 12)),
                      const SizedBox(height: 6),
                      for (final e in againstEvidence) ListRow(title: e.description),
                    ],
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('Failed to load evidence: $e'),
              ),
              if (!courtCase.isResolved) ...[
                const SizedBox(height: 20),
                _buildEvidenceEntryForm(),
                const SizedBox(height: 12),
                Consumer(
                  builder: (context, ref, _) {
                    final geminiConfigured = ref.watch(geminiConfiguredProvider);
                    return geminiConfigured.when(
                      data: (configured) => Text(
                        configured
                            ? 'Gemini is configured -- will attempt a richer verdict first, falling back to the deterministic engine if unavailable.'
                            : 'No Gemini API key configured -- verdict will be computed by the deterministic evidence-ratio engine.',
                        style: const TextStyle(color: AegisColors.textTertiary, fontSize: 11),
                      ),
                      loading: () => const SizedBox.shrink(),
                      error: (_, __) => const SizedBox.shrink(),
                    );
                  },
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _resolving ? null : _resolve,
                  child: _resolving
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Text('Reach a Verdict'),
                ),
              ],
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Failed to load case: $e')),
      ),
    );
  }

  Widget _buildVerdictCard(CourtCase courtCase) {
    final color = CourtVerdictPresentation.color(courtCase.verdict!);
    final tierLabel = courtCase.generationTier == CourtGenerationTier.gemini
        ? 'Gemini'
        : 'Deterministic';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusPill(label: CourtVerdictPresentation.label(courtCase.verdict!), color: color),
              const SizedBox(width: 12),
              Text(
                'Confidence: ${((courtCase.confidence ?? 0) * 100).round()}%',
                style: const TextStyle(color: AegisColors.textPrimary, fontSize: 13),
              ),
              const Spacer(),
              Text(tierLabel, style: const TextStyle(color: AegisColors.textTertiary, fontSize: 11)),
            ],
          ),
          if (courtCase.analysis != null && courtCase.analysis!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              courtCase.analysis!,
              style: const TextStyle(color: AegisColors.textSecondary, fontSize: 13, height: 1.4),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEvidenceEntryForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<EvidenceSide>(
          segments: const [
            ButtonSegment(value: EvidenceSide.forClaim, label: Text('For')),
            ButtonSegment(value: EvidenceSide.againstClaim, label: Text('Against')),
          ],
          selected: {_selectedSide},
          onSelectionChanged: (selection) => setState(() => _selectedSide = selection.first),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _evidenceController,
          decoration: const InputDecoration(labelText: 'Evidence'),
          maxLines: 2,
        ),
        const SizedBox(height: 10),
        OutlinedButton(onPressed: _addEvidence, child: const Text('Add Evidence')),
      ],
    );
  }
}
