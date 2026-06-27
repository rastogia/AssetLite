import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/database/app_database.dart';
import '../../providers/app_providers.dart';
import '../../shared/widgets/common_widgets.dart';
import 'asset_detail_screen.dart';

class ArchivedAssetsScreen extends ConsumerWidget {
  const ArchivedAssetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final archivedAsync = ref.watch(archivedAssetsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Archived assets')),
      body: archivedAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (List<Asset> assets) {
          if (assets.isEmpty) {
            return const Center(child: Text('No archived assets'));
          }
          return ListView.builder(
            itemCount: assets.length,
            padding: const EdgeInsets.all(8),
            itemBuilder: (context, index) {
              final asset = assets[index];
              final typeLabel = AssetType.values
                  .firstWhere((t) => t.name == asset.type, orElse: () => AssetType.other)
                  .label;
              return Card(
                child: ListTile(
                  leading: EventThumbnail(path: asset.anchorThumbPath, size: 48),
                  title: Text(asset.displayName),
                  subtitle: Text(typeLabel),
                  trailing: IconButton(
                    icon: const Icon(Icons.unarchive_outlined),
                    tooltip: 'Restore',
                    onPressed: () async {
                      await ref.read(assetRepositoryProvider).unarchiveAsset(asset.id);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${asset.displayName} restored')),
                        );
                      }
                    },
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AssetDetailScreen(assetId: asset.id),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
