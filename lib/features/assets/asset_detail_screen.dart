import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/database/app_database.dart';
import '../../core/domain/event_logic.dart';
import '../../core/utils/pdf_export_service.dart';
import '../../providers/app_providers.dart';
import '../../shared/widgets/common_widgets.dart';
import 'event_detail_screen.dart';

class AssetDetailScreen extends ConsumerStatefulWidget {
  const AssetDetailScreen({super.key, required this.assetId});

  final String assetId;

  @override
  ConsumerState<AssetDetailScreen> createState() => _AssetDetailScreenState();
}

class _AssetDetailScreenState extends ConsumerState<AssetDetailScreen> {
  EventType? _filter;

  @override
  Widget build(BuildContext context) {
    final assetAsync = ref.watch(assetByIdProvider(widget.assetId));
    final eventsAsync = ref.watch(assetEventsProvider(widget.assetId));

    return assetAsync.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('Error: $e'))),
      data: (asset) {
        if (asset == null) {
          return const Scaffold(body: Center(child: Text('Asset not found')));
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(asset.displayName),
            actions: [
              IconButton(
                icon: const Icon(Icons.picture_as_pdf_outlined),
                tooltip: 'Export timeline PDF',
                onPressed: () => _exportPdf(context, asset, eventsAsync),
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => _renameAsset(context, asset),
              ),
              PopupMenuButton<String>(
                onSelected: (value) async {
                  if (value == 'archive') {
                    await _confirmArchive(context, asset);
                  } else if (value == 'unarchive') {
                    await ref.read(assetRepositoryProvider).unarchiveAsset(asset.id);
                    if (context.mounted) Navigator.pop(context);
                  }
                },
                itemBuilder: (_) => [
                  if (!asset.archived)
                    const PopupMenuItem(
                      value: 'archive',
                      child: Text('Archive asset'),
                    )
                  else
                    const PopupMenuItem(
                      value: 'unarchive',
                      child: Text('Restore asset'),
                    ),
                ],
              ),
            ],
          ),
          body: eventsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (List<Event> events) {
              final filtered = _filter == null
                  ? events
                  : events.where((e) => e.eventType == _filter!.name).toList();

              return FutureBuilder<LastDateResult?>(
                future: ref
                    .read(eventRepositoryProvider)
                    .getLastDateForAsset(widget.assetId),
                builder: (context, lastSnap) {
                  final last = lastSnap.data;
                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (last != null)
                        Card(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(last.label,
                                    style: Theme.of(context).textTheme.labelLarge),
                                Text(
                                  formatDate(last.timestamp),
                                  style: Theme.of(context).textTheme.headlineSmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                      const SizedBox(height: 16),
                      Text('Filter', style: Theme.of(context).textTheme.titleSmall),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          FilterChip(
                            label: const Text('All'),
                            selected: _filter == null,
                            onSelected: (_) => setState(() => _filter = null),
                          ),
                          ...EventType.values.map(
                            (t) => FilterChip(
                              label: Text(t.label),
                              selected: _filter == t,
                              onSelected: (_) =>
                                  setState(() => _filter = _filter == t ? null : t),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text('Timeline', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      if (filtered.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(child: Text('No events yet')),
                        )
                      else
                        ...filtered.map(
                          (event) => _TimelineTile(event: event),
                        ),
                    ],
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  Future<void> _exportPdf(
    BuildContext context,
    Asset asset,
    AsyncValue<List<Event>> eventsAsync,
  ) async {
    final events = eventsAsync.valueOrNull ?? [];
    final repo = ref.read(eventRepositoryProvider);
    try {
      await PdfExportService.exportAssetTimeline(
        asset: asset,
        events: events,
        getAttachment: repo.getFirstAttachment,
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Export failed: $e')),
        );
      }
    }
  }

  Future<void> _renameAsset(BuildContext context, Asset asset) async {
    final controller = TextEditingController(text: asset.displayName);
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rename asset'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Display name'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (name != null && name.isNotEmpty) {
      await ref.read(assetRepositoryProvider).renameAsset(asset.id, name);
    }
  }

  Future<void> _confirmArchive(BuildContext context, Asset asset) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Archive asset?'),
        content: Text(
          '${asset.displayName} will be hidden from the home strip. '
          'You can restore it from Settings → Archived assets.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Archive')),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(assetRepositoryProvider).archiveAsset(asset.id);
      if (context.mounted) Navigator.pop(context);
    }
  }
}

class _TimelineTile extends ConsumerWidget {
  const _TimelineTile({required this.event});

  final Event event;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: ref.read(eventRepositoryProvider).getFirstAttachment(event.id),
      builder: (context, snap) {
        final attachment = snap.data;
        final typeLabel = event.eventType != null
            ? EventType.values.byName(event.eventType!).label
            : 'Activity';
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: attachment != null
                ? EventThumbnail(path: attachment.localPath, size: 56)
                : const Icon(Icons.event),
            title: Text(typeLabel),
            subtitle: Text(formatTimestamp(event.createdTs)),
            trailing: attachment != null ? const Icon(Icons.chevron_right) : null,
            onTap: attachment == null
                ? null
                : () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EventDetailScreen(
                          event: event,
                          attachment: attachment,
                        ),
                      ),
                    ),
          ),
        );
      },
    );
  }
}
