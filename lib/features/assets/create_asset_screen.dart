import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/constants/app_constants.dart';
import '../../providers/app_providers.dart';

class CreateAssetScreen extends ConsumerStatefulWidget {
  const CreateAssetScreen({super.key});

  @override
  ConsumerState<CreateAssetScreen> createState() => _CreateAssetScreenState();
}

class _CreateAssetScreenState extends ConsumerState<CreateAssetScreen> {
  AssetType _type = AssetType.ac;
  File? _anchorPhoto;
  final _extraPhotos = <File>[];
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Asset')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Pick type (optional)', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: AssetType.values.map((type) {
              return ChoiceChip(
                label: Text(type.label),
                selected: _type == type,
                onSelected: (_) => setState(() => _type = type),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Text('Anchor photo', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          if (_anchorPhoto != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(_anchorPhoto!, height: 200, width: double.infinity, fit: BoxFit.cover),
            )
          else
            OutlinedButton.icon(
              onPressed: _takeAnchorPhoto,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Take anchor photo'),
            ),
          const SizedBox(height: 12),
          if (_anchorPhoto != null)
            TextButton.icon(
              onPressed: _addExtraPhoto,
              icon: const Icon(Icons.add_a_photo),
              label: const Text('Add more photos (optional)'),
            ),
          if (_extraPhotos.isNotEmpty)
            SizedBox(
              height: 80,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _extraPhotos.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) => ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(_extraPhotos[i], width: 80, height: 80, fit: BoxFit.cover),
                ),
              ),
            ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: _anchorPhoto != null && !_saving ? _save : null,
            child: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save asset'),
          ),
        ],
      ),
    );
  }

  Future<void> _takeAnchorPhoto() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera, imageQuality: 85);
    if (image != null) {
      setState(() => _anchorPhoto = File(image.path));
    }
  }

  Future<void> _addExtraPhoto() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera, imageQuality: 85);
    if (image != null) {
      setState(() => _extraPhotos.add(File(image.path)));
    }
  }

  Future<void> _save() async {
    if (_anchorPhoto == null) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(assetRepositoryProvider);
      await repo.createAsset(
        type: _type,
        anchorPhoto: _anchorPhoto!,
        extraPhotos: _extraPhotos,
      );
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
