import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/court_providers.dart';

class CourtNewCaseScreen extends ConsumerStatefulWidget {
  const CourtNewCaseScreen({super.key});

  @override
  ConsumerState<CourtNewCaseScreen> createState() => _CourtNewCaseScreenState();
}

class _CourtNewCaseScreenState extends ConsumerState<CourtNewCaseScreen> {
  final _claimController = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _claimController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final claim = _claimController.text.trim();
    if (claim.isEmpty) return;

    setState(() => _submitting = true);
    try {
      final courtCase = await ref.read(courtCaseListProvider.notifier).createCase(claim);
      if (mounted) context.pushReplacement('/court/${courtCase.id}');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Court Case')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'State the self-doubt claim you want to bring to Court. '
              'You will add evidence for and against it next.',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _claimController,
              autofocus: true,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Claim',
                hintText: 'e.g. "I am not making any real progress"',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('Open Case'),
            ),
          ],
        ),
      ),
    );
  }
}
