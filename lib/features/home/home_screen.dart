import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/database/app_database.dart';
import '../../providers/app_providers.dart';
import '../assets/create_asset_screen.dart';
import '../assets/asset_detail_screen.dart';
import '../capture/capture_screen.dart';
import '../inbox/unsorted_inbox_screen.dart';
import '../settings/settings_screen.dart';
import '../../shared/widgets/common_widgets.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assetsAsync = ref.watch(activeAssetsProvider);
    final unsortedAsync = ref.watch(unsortedCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AssetLite'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: assetsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (List<Asset> assets) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Your assets', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ...assets.map(
                      (a) => AssetStripItem(
                        asset: a,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AssetDetailScreen(assetId: a.id),
                          ),
                        ),
                      ),
                    ),
                    _AddAssetTile(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CreateAssetScreen(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Text('Quick actions', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              _ActionTile(
                icon: Icons.build_circle_outlined,
                title: 'Capture Service Proof',
                subtitle: 'Photo or file — attach in 0–1 taps',
                onTap: () => _openCapture(context, EventType.service),
              ),
              _ActionTile(
                icon: Icons.report_problem_outlined,
                title: 'Capture Issue',
                subtitle: 'Log a problem with photo or voice',
                onTap: () => _openCapture(context, EventType.issue),
              ),
              _ActionTile(
                icon: Icons.inbox_outlined,
                title: 'Unsorted inbox',
                subtitle: unsortedAsync.when(
                  data: (count) => count > 0 ? '$count items waiting' : 'All sorted',
                  loading: () => 'Loading…',
                  error: (_, __) => 'Tap to review',
                ),
                trailing: unsortedAsync.maybeWhen(
                  data: (count) => count > 0
                      ? CircleAvatar(
                          radius: 14,
                          child: Text('$count', style: const TextStyle(fontSize: 12)),
                        )
                      : null,
                  orElse: () => null,
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const UnsortedInboxScreen()),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _openCapture(BuildContext context, EventType? defaultType) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CaptureScreen(defaultEventType: defaultType),
      ),
    );
  }
}

class _AddAssetTile extends StatelessWidget {
  const _AddAssetTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 88,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, color: Theme.of(context).colorScheme.primary),
            const Text('Add', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: trailing ?? const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
