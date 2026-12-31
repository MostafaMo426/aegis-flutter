import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/theme/aegis_colors.dart';
import '../../../../shared/widgets/list_row.dart';
import '../../../awareness/presentation/providers/awareness_providers.dart';
import '../../../court/presentation/providers/court_providers.dart';
import '../providers/settings_providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _exporting = false;
  final _apiKeyController = TextEditingController();
  bool _savingApiKey = false;
  bool _obscureApiKey = true;

  @override
  void dispose() {
    _apiKeyController.dispose();
    super.dispose();
  }

  Future<void> _requestUsageAccess() async {
    await ref.read(usageStatsChannelProvider).openUsageAccessSettings();
    ref.invalidate(permissionStatusProvider);
  }

  Future<void> _requestNotifications() async {
    await ref.read(permissionChannelProvider).requestNotificationPermission();
    ref.invalidate(permissionStatusProvider);
  }

  Future<void> _requestBatteryExemption() async {
    await ref.read(permissionChannelProvider).requestIgnoreBatteryOptimizations();
    ref.invalidate(permissionStatusProvider);
  }

  Future<void> _saveApiKey() async {
    final key = _apiKeyController.text.trim();
    if (key.isEmpty) return;
    setState(() => _savingApiKey = true);
    try {
      await ref.read(apiKeyStoreProvider).setGeminiApiKey(key);
      _apiKeyController.clear();
      ref.invalidate(geminiConfiguredProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gemini API key saved.')),
        );
      }
    } finally {
      if (mounted) setState(() => _savingApiKey = false);
    }
  }

  Future<void> _clearApiKey() async {
    await ref.read(apiKeyStoreProvider).clearGeminiApiKey();
    ref.invalidate(geminiConfiguredProvider);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gemini API key removed. AI will use the deterministic engine only.')),
      );
    }
  }

  Future<void> _confirmAndExport() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AegisColors.surfaceCard,
        title: const Text('Export unencrypted data?'),
        content: const Text(
          'This file will not be encrypted. It will contain your Missions, '
          'Court claims, and Non-Negotiables. Only share it somewhere you trust.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Export'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _exporting = true);
    try {
      final result = await ref.read(dataExportServiceProvider).exportToJsonFile();
      if (!mounted) return;
      result.when(
        success: (path) {
          Share.shareXFiles([XFile(path)], text: 'AEGIS data export');
        },
        failure: (f) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Export failed: ${f.message}')),
          );
        },
      );
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusAsync = ref.watch(permissionStatusProvider);
    final geminiConfiguredAsync = ref.watch(geminiConfiguredProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionHeader('Monitoring'),
          statusAsync.when(
            data: (status) => Column(
              children: [
                ListRow(
                  title: 'Usage Access',
                  subtitle: status.hasUsageAccess ? 'Granted' : 'Not granted -- required for monitoring',
                  trailing: status.hasUsageAccess
                      ? const Icon(Icons.check_circle, color: AegisColors.green400)
                      : TextButton(onPressed: _requestUsageAccess, child: const Text('Grant')),
                ),
                ListRow(
                  title: 'Notifications',
                  subtitle: status.hasNotificationPermission ? 'Granted' : 'Not granted',
                  trailing: status.hasNotificationPermission
                      ? const Icon(Icons.check_circle, color: AegisColors.green400)
                      : TextButton(onPressed: _requestNotifications, child: const Text('Grant')),
                ),
                ListRow(
                  title: 'Battery Optimization',
                  subtitle: status.isIgnoringBatteryOptimizations
                      ? 'Exempted -- improves monitoring reliability'
                      : 'Not exempted -- monitoring may be interrupted by the OS',
                  trailing: status.isIgnoringBatteryOptimizations
                      ? const Icon(Icons.check_circle, color: AegisColors.green400)
                      : TextButton(onPressed: _requestBatteryExemption, child: const Text('Fix')),
                ),
              ],
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Could not read permission status: $e'),
          ),
          const SizedBox(height: 24),
          const SectionHeader('AI'),
          geminiConfiguredAsync.when(
            data: (configured) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  configured
                      ? 'Gemini is configured. Agents that support Tier 1 will try it first, '
                          'falling back to the on-device deterministic engine if it is unreachable.'
                      : 'No Gemini API key configured. All agents run entirely on-device using '
                          'the deterministic engine -- no data ever leaves this phone.',
                  style: const TextStyle(color: AegisColors.textSecondary, fontSize: 13),
                ),
                const SizedBox(height: 12),
                if (configured)
                  OutlinedButton.icon(
                    onPressed: _clearApiKey,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Remove API Key'),
                  )
                else ...[
                  TextField(
                    controller: _apiKeyController,
                    obscureText: _obscureApiKey,
                    decoration: InputDecoration(
                      labelText: 'Gemini API Key',
                      suffixIcon: IconButton(
                        icon: Icon(_obscureApiKey ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                        onPressed: () => setState(() => _obscureApiKey = !_obscureApiKey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _savingApiKey ? null : _saveApiKey,
                    child: _savingApiKey
                        ? const SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('Save API Key'),
                  ),
                ],
              ],
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Could not read AI configuration: $e'),
          ),
          const SizedBox(height: 24),
          const SectionHeader('Your Data'),
          const Text(
            'AEGIS stores everything locally on this device, encrypted at rest. '
            'Cloud sync is not connected in this build. Names mentioned in Court claims '
            'and evidence are redacted to generic roles before ever being sent to Gemini, '
            'and restored locally afterward -- the redaction key never leaves this device.',
            style: TextStyle(color: AegisColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _exporting ? null : _confirmAndExport,
            icon: _exporting
                ? const SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.download_outlined),
            label: const Text('Export My Data (JSON)'),
          ),
        ],
      ),
    );
  }
}
