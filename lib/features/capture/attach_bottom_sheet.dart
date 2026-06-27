import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/database/app_database.dart';
import '../../providers/app_providers.dart';
import '../../shared/widgets/common_widgets.dart';

/// Bottom sheet for attaching a captured event to an asset (0–1 taps).
class AttachBottomSheet extends ConsumerStatefulWidget {
  const AttachBottomSheet({
    super.key,
    required this.eventId,
    this.defaultEventType,
  });

  final String eventId;
  final EventType? defaultEventType;

  static Future<bool?> show(
    BuildContext context, {
    required String eventId,
    EventType? defaultEventType,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AttachBottomSheet(
        eventId: eventId,
        defaultEventType: defaultEventType,
      ),
    );
  }

  @override
  ConsumerState<AttachBottomSheet> createState() => _AttachBottomSheetState();
}

class _AttachBottomSheetState extends ConsumerState<AttachBottomSheet> {
  EventType? _eventType;
  String? _selectedAssetId;

  @override
  void initState() {
    super.initState();
    _eventType = widget.defaultEventType;
    _loadSuggested();
  }

  Future<void> _loadSuggested() async {
    final suggested =
        await ref.read(eventRepositoryProvider).getSuggestedAssetId();
    if (mounted) setState(() => _selectedAssetId = suggested);
  }

  @override
  Widget build(BuildContext context) {
    final assetsAsync = ref.watch(activeAssetsProvider);

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Attach to', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            'Suggested asset is highlighted — tap once to confirm.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          assetsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
            data: (List<Asset> assets) {
              if (assets.isEmpty) {
                return const Text('No assets yet. Create one from Home first.');
              }
              return Column(
                children: assets.map((asset) {
                  final isSuggested = asset.id == _selectedAssetId;
                  return Card(
                    color: isSuggested
                        ? Theme.of(context).colorScheme.primaryContainer
                        : null,
                    child: ListTile(
                      leading: Icon(iconForAssetType(asset.type)),
                      title: Text(asset.displayName),
                      subtitle: isSuggested ? const Text('Last used') : null,
                      trailing: isSuggested
                          ? const Icon(Icons.check_circle)
                          : null,
                      onTap: () => _attach(asset.id),
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 16),
          Text('Event type (optional)',
              style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: EventType.values.map((type) {
              return ChoiceChip(
                label: Text(type.label),
                selected: _eventType == type,
                onSelected: (_) => setState(() => _eventType = type),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: _skip,
            child: const Text('Skip (Unsorted)'),
          ),
        ],
      ),
    );
  }

  Future<void> _attach(String assetId) async {
    await ref.read(eventRepositoryProvider).attachToAsset(
          eventId: widget.eventId,
          assetId: assetId,
          eventType: _eventType,
        );
    if (mounted) Navigator.pop(context, true);
  }

  Future<void> _skip() async {
    await ref.read(eventRepositoryProvider).leaveUnsorted(widget.eventId);
    if (mounted) Navigator.pop(context, false);
  }
}
