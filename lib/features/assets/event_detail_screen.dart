import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../../core/database/app_database.dart';
import '../../core/utils/pdf_export_service.dart';
import '../../shared/widgets/common_widgets.dart';

class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({
    super.key,
    required this.event,
    required this.attachment,
  });

  final Event event;
  final Attachment attachment;

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  AudioPlayer? _player;
  bool _playing = false;

  @override
  void dispose() {
    _player?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final att = widget.attachment;
    final isImage = PdfExportService.isImageAttachment(att);
    final isAudio = PdfExportService.isAudioAttachment(att);
    final isPdf = PdfExportService.isPdfAttachment(att);

    return Scaffold(
      appBar: AppBar(
        title: Text(formatTimestamp(widget.event.createdTs)),
        actions: [
          if (!isImage)
            IconButton(
              icon: const Icon(Icons.open_in_new),
              tooltip: 'Open with system app',
              onPressed: () => PdfExportService.openAttachment(att),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (isImage)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: InteractiveViewer(
                child: Image.file(
                  File(att.localPath),
                  fit: BoxFit.contain,
                ),
              ),
            )
          else if (isAudio)
            _AudioPlayerCard(
              path: att.localPath,
              player: _player ??= AudioPlayer(),
              playing: _playing,
              onPlayingChanged: (v) => setState(() => _playing = v),
            )
          else
            Card(
              child: ListTile(
                leading: Icon(isPdf ? Icons.picture_as_pdf : Icons.insert_drive_file),
                title: Text(att.mime),
                subtitle: Text(att.localPath.split(Platform.pathSeparator).last),
                trailing: const Icon(Icons.open_in_new),
                onTap: () => PdfExportService.openAttachment(att),
              ),
            ),
          const SizedBox(height: 16),
          ListTile(
            title: const Text('Type'),
            subtitle: Text(att.type),
          ),
          ListTile(
            title: const Text('Size'),
            subtitle: Text('${(att.sizeBytes / 1024).toStringAsFixed(1)} KB'),
          ),
          if (widget.event.locationLat != null)
            ListTile(
              title: const Text('Location'),
              subtitle: Text(
                '${widget.event.locationLat!.toStringAsFixed(4)}, '
                '${widget.event.locationLng!.toStringAsFixed(4)} '
                '(±${widget.event.locationAcc?.toStringAsFixed(0) ?? '?'} m)',
              ),
            ),
        ],
      ),
    );
  }
}

class _AudioPlayerCard extends StatefulWidget {
  const _AudioPlayerCard({
    required this.path,
    required this.player,
    required this.playing,
    required this.onPlayingChanged,
  });

  final String path;
  final AudioPlayer player;
  final bool playing;
  final ValueChanged<bool> onPlayingChanged;

  @override
  State<_AudioPlayerCard> createState() => _AudioPlayerCardState();
}

class _AudioPlayerCardState extends State<_AudioPlayerCard> {
  @override
  void initState() {
    super.initState();
    widget.player.onPlayerComplete.listen((_) {
      widget.onPlayingChanged(false);
    });
  }

  Future<void> _toggle() async {
    if (widget.playing) {
      await widget.player.pause();
      widget.onPlayingChanged(false);
    } else {
      await widget.player.play(DeviceFileSource(widget.path));
      widget.onPlayingChanged(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(Icons.audiotrack, size: 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _toggle,
              icon: Icon(widget.playing ? Icons.pause : Icons.play_arrow),
              label: Text(widget.playing ? 'Pause' : 'Play'),
            ),
          ],
        ),
      ),
    );
  }
}
