import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../providers/app_providers.dart';
import '../assets/archived_assets_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _autoAttach = true;
  bool _promptOnCapture = true;
  bool _locationCapture = false;
  RetentionOption _retention = RetentionOption.forever;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final settings = ref.read(settingsRepositoryProvider);
    final autoAttach = await settings.getAutoAttach();
    final prompt = await settings.getPromptOnCapture();
    final location = await settings.getLocationCapture();
    final retention = await settings.getRetention();
    if (mounted) {
      setState(() {
        _autoAttach = autoAttach;
        _promptOnCapture = prompt;
        _locationCapture = location;
        _retention = retention;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Auto-attach to last used asset'),
            subtitle: const Text('When off, always show attach sheet'),
            value: _autoAttach,
            onChanged: (v) async {
              await ref.read(settingsRepositoryProvider).setAutoAttach(v);
              setState(() => _autoAttach = v);
            },
          ),
          SwitchListTile(
            title: const Text('Prompt on capture'),
            subtitle: const Text('Show attach sheet after each capture'),
            value: _promptOnCapture,
            onChanged: (v) async {
              await ref.read(settingsRepositoryProvider).setPromptOnCapture(v);
              setState(() => _promptOnCapture = v);
            },
          ),
          SwitchListTile(
            title: const Text('Capture coarse location'),
            subtitle: const Text('Opt-in: attach GPS to new events when available'),
            value: _locationCapture,
            onChanged: (v) async {
              await ref.read(settingsRepositoryProvider).setLocationCapture(v);
              setState(() => _locationCapture = v);
            },
          ),
          const Divider(),
          ListTile(
            title: const Text('Retention'),
            subtitle: Text(_retention.label),
          ),
          ...RetentionOption.values.map(
            (option) => RadioListTile<RetentionOption>(
              title: Text(option.label),
              value: option,
              groupValue: _retention,
              onChanged: (v) async {
                if (v == null) return;
                await ref.read(settingsRepositoryProvider).setRetention(v);
                await ref.read(eventRepositoryProvider).applyRetentionPolicy();
                setState(() => _retention = v);
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.archive_outlined),
            title: const Text('Archived assets'),
            subtitle: const Text('View and restore archived items'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ArchivedAssetsScreen()),
            ),
          ),
          const Divider(),
          ListTile(
            title: Text(
              'Delete all data',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            subtitle: const Text('Wipes database and all local files'),
            onTap: _confirmDeleteAll,
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete all data?'),
        content: const Text(
          'This permanently deletes all assets, events, attachments, and settings. This cannot be undone.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete everything'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(eventRepositoryProvider).deleteAllData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All data deleted')),
        );
        Navigator.pop(context);
      }
    }
  }
}
