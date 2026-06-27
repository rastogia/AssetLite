import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../providers/app_providers.dart';
import '../../shared/widgets/common_widgets.dart';

class UnsortedInboxScreen extends ConsumerStatefulWidget {
  const UnsortedInboxScreen({super.key});

  @override
  ConsumerState<UnsortedInboxScreen> createState() =>
      _UnsortedInboxScreenState();
}

class _UnsortedInboxScreenState extends ConsumerState<UnsortedInboxScreen> {
  final _selected = <String>{};
  bool _multiSelect = false;

  @override
  Widget build(BuildContext context) {
    final eventsAsync = ref.watch(unsortedEventsProvider);
    final assetsAsync = ref.watch(activeAssetsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Unsorted inbox'),
        actions: [
          if (_multiSelect && _selected.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.link),
              tooltip: 'Assign selected',
              onPressed: () => _batchAssign(context, assetsAsync),
            ),
          IconButton(
            icon: Icon(_multiSelect ? Icons.close : Icons.checklist),
            onPressed: () => setState(() {
              _multiSelect = !_multiSelect;
              _selected.clear();
            }),
          ),
        ],
      ),
      body: eventsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (List<Event> events) {
          if (events.isEmpty) {
            return const Center(child: Text('Inbox is empty'));
          }
          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
              return _InboxItem(
                event: event,
                multiSelect: _multiSelect,
                selected: _selected.contains(event.id),
                onSelect: () => setState(() {
                  if (_selected.contains(event.id)) {
                    _selected.remove(event.id);
                  } else {
                    _selected.add(event.id);
                  }
                }),
                onSwipeAssign: () => _swipeAssign(event.id),
                onSwipeSkip: () => _swipeSkip(context),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _swipeAssign(String eventId) async {
    final assetId =
        await ref.read(eventRepositoryProvider).getSwipeAssignAssetId();
    if (assetId == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Create an asset first, then swipe to assign')),
        );
      }
      return;
    }
    await ref.read(eventRepositoryProvider).attachToAsset(
          eventId: eventId,
          assetId: assetId,
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Assigned to last asset')),
      );
    }
  }

  void _swipeSkip(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Skipped — kept in inbox')),
    );
  }

  Future<void> _batchAssign(
    BuildContext context,
    AsyncValue<List<Asset>> assetsAsync,
  ) async {
    final assets = assetsAsync.valueOrNull;
    if (assets == null || assets.isEmpty) return;

    if (!context.mounted) return;
    final asset = await showModalBottomSheet<Asset>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(title: Text('Assign to asset')),
            ...assets.map(
              (a) => ListTile(
                leading: Icon(iconForAssetType(a.type)),
                title: Text(a.displayName),
                onTap: () => Navigator.pop(ctx, a),
              ),
            ),
          ],
        ),
      ),
    );

    if (asset == null) return;

    await ref.read(settingsRepositoryProvider).setLastSelectedAssetId(asset.id);
    await ref.read(eventRepositoryProvider).batchAssignToAsset(
          eventIds: _selected.toList(),
          assetId: asset.id,
        );

    if (mounted) {
      setState(() {
        _selected.clear();
        _multiSelect = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Assigned to ${asset.displayName}')),
      );
    }
  }
}

class _InboxItem extends ConsumerWidget {
  const _InboxItem({
    required this.event,
    required this.multiSelect,
    required this.selected,
    required this.onSelect,
    required this.onSwipeAssign,
    required this.onSwipeSkip,
  });

  final Event event;
  final bool multiSelect;
  final bool selected;
  final VoidCallback onSelect;
  final Future<void> Function() onSwipeAssign;
  final VoidCallback onSwipeSkip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: ref.read(eventRepositoryProvider).getFirstAttachment(event.id),
      builder: (context, snap) {
        final attachment = snap.data;
        final tile = Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: ListTile(
            leading: multiSelect
                ? Checkbox(value: selected, onChanged: (_) => onSelect())
                : attachment != null
                    ? EventThumbnail(path: attachment.localPath, size: 72)
                    : const Icon(Icons.inbox),
            title: Text(formatTimestamp(event.createdTs)),
            subtitle: const Text('Swipe right → assign · left → skip'),
            onTap: multiSelect ? onSelect : null,
          ),
        );

        if (multiSelect) return tile;

        return Dismissible(
          key: ValueKey(event.id),
          direction: DismissDirection.horizontal,
          background: Container(
            color: Colors.green.shade100,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 24),
            child: const Icon(Icons.link, color: Colors.green),
          ),
          secondaryBackground: Container(
            color: Colors.grey.shade200,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 24),
            child: const Icon(Icons.skip_next),
          ),
          confirmDismiss: (direction) async {
            if (direction == DismissDirection.startToEnd) {
              await onSwipeAssign();
              return true;
            }
            if (direction == DismissDirection.endToStart) {
              onSwipeSkip();
              return false;
            }
            return false;
          },
          child: tile,
        );
      },
    );
  }
}
