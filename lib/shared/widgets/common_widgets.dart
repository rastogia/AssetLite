import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_constants.dart';
import '../../core/database/app_database.dart';

class EventThumbnail extends StatelessWidget {
  const EventThumbnail({super.key, required this.path, this.size = 72});

  final String path;
  final double size;

  @override
  Widget build(BuildContext context) {
    final file = File(path);
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: file.existsSync()
          ? Image.file(
              file,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _placeholder(size),
            )
          : _placeholder(size),
    );
  }

  Widget _placeholder(double size) {
    return Container(
      width: size,
      height: size,
      color: Colors.grey.shade200,
      child: Icon(Icons.insert_drive_file, size: size * 0.4),
    );
  }
}

class AssetStripItem extends StatelessWidget {
  const AssetStripItem({
    super.key,
    required this.asset,
    required this.onTap,
  });

  final Asset asset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: 88,
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: EventThumbnail(path: asset.anchorThumbPath, size: 64),
              ),
              const SizedBox(height: 4),
              Text(
                asset.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

IconData iconForAssetType(String type) => switch (type) {
      'ac' => Icons.ac_unit,
      'car' => Icons.directions_car,
      'appliance' => Icons.kitchen,
      _ => Icons.category,
    };

class EventTypeChips extends StatelessWidget {
  const EventTypeChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final EventType? selected;
  final ValueChanged<EventType?> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: EventType.values.map((type) {
        final isSelected = selected == type;
        return FilterChip(
          label: Text(type.label),
          selected: isSelected,
          onSelected: (_) => onSelected(isSelected ? null : type),
        );
      }).toList(),
    );
  }
}

String formatTimestamp(int ms) =>
    DateFormat.yMMMd().add_jm().format(DateTime.fromMillisecondsSinceEpoch(ms));

String formatDate(DateTime dt) => DateFormat.yMMMd().format(dt);
