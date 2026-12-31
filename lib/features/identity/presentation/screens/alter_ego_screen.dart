import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/identity_providers.dart';

class AlterEgoScreen extends ConsumerStatefulWidget {
  const AlterEgoScreen({super.key});

  @override
  ConsumerState<AlterEgoScreen> createState() => _AlterEgoScreenState();
}

class _AlterEgoScreenState extends ConsumerState<AlterEgoScreen> {
  final _nameController = TextEditingController();
  final _missionController = TextEditingController();
  final _valuesController = TextEditingController();
  bool _loaded = false;

  @override
  void dispose() {
    _nameController.dispose();
    _missionController.dispose();
    _valuesController.dispose();
    super.dispose();
  }

  void _populateIfNeeded(dynamic alterEgo) {
    if (_loaded || alterEgo == null) return;
    _nameController.text = alterEgo.name as String;
    _missionController.text = alterEgo.missionStatement as String;
    _valuesController.text = (alterEgo.values as List<String>).join(', ');
    _loaded = true;
  }

  Future<void> _save() async {
    final values = _valuesController.text
        .split(',')
        .map((v) => v.trim())
        .where((v) => v.isNotEmpty)
        .toList();

    await ref.read(alterEgoProvider.notifier).save(
          name: _nameController.text.trim(),
          missionStatement: _missionController.text.trim(),
          values: values,
        );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('AlterEgo saved.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final alterEgoAsync = ref.watch(alterEgoProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('AlterEgo')),
      body: alterEgoAsync.when(
        data: (alterEgo) {
          _populateIfNeeded(alterEgo);
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'The operator you are becoming -- a reference document, '
                  'not a scored assessment.',
                  style: TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _missionController,
                  decoration: const InputDecoration(labelText: 'Mission Statement'),
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _valuesController,
                  decoration: const InputDecoration(
                    labelText: 'Values',
                    hintText: 'Comma-separated, e.g. Discipline, Integrity, Curiosity',
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: _save, child: const Text('Save')),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Failed to load: $e')),
      ),
    );
  }
}
