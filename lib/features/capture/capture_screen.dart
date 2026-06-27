import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../core/constants/app_constants.dart';
import '../../providers/app_providers.dart';
import 'attach_bottom_sheet.dart';

class CaptureScreen extends ConsumerStatefulWidget {
  const CaptureScreen({super.key, this.defaultEventType});

  final EventType? defaultEventType;

  @override
  ConsumerState<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends ConsumerState<CaptureScreen> {
  bool _busy = false;
  final _recorder = AudioRecorder();

  @override
  void dispose() {
    _recorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Capture')),
      body: _busy
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _CaptureOption(
                  icon: Icons.camera_alt,
                  title: 'Photo',
                  subtitle: 'Take a photo with camera',
                  onTap: () => _capturePhoto(ImageSource.camera, AttachmentType.photo),
                ),
                _CaptureOption(
                  icon: Icons.photo_library_outlined,
                  title: 'Upload photo / screenshot',
                  subtitle: 'Pick from gallery (saved as screenshot type)',
                  onTap: () =>
                      _capturePhoto(ImageSource.gallery, AttachmentType.screenshot),
                ),
                _CaptureOption(
                  icon: Icons.upload_file,
                  title: 'Upload file / PDF',
                  subtitle: 'Receipt or invoice document',
                  onTap: _pickFile,
                ),
                _CaptureOption(
                  icon: Icons.mic_outlined,
                  title: 'Record voice',
                  subtitle: 'Record audio in-app',
                  onTap: _recordVoice,
                ),
                _CaptureOption(
                  icon: Icons.audio_file_outlined,
                  title: 'Pick audio file',
                  subtitle: 'Choose an existing recording',
                  onTap: _pickAudio,
                ),
              ],
            ),
    );
  }

  Future<void> _capturePhoto(ImageSource source, AttachmentType type) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: source, imageQuality: 85);
    if (image == null) return;
    await _saveEvent(
      File(image.path),
      type,
      mime: type == AttachmentType.screenshot ? 'image/png' : 'image/jpeg',
    );
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );
    if (result == null || result.files.single.path == null) return;
    final path = result.files.single.path!;
    final attachmentType = path.toLowerCase().endsWith('.pdf')
        ? AttachmentType.file
        : AttachmentType.photo;
    await _saveEvent(File(path), attachmentType);
  }

  Future<void> _pickAudio() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'm4a', 'wav', 'aac'],
    );
    if (result == null || result.files.single.path == null) return;
    await _saveEvent(File(result.files.single.path!), AttachmentType.audio);
  }

  Future<void> _recordVoice() async {
    if (!await _recorder.hasPermission()) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Microphone permission required')),
        );
      }
      return;
    }

    final dir = await getTemporaryDirectory();
    final path =
        '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';

    if (!mounted) return;
    final stop = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => _RecordingDialog(
        recorder: _recorder,
        path: path,
      ),
    );

    if (stop == true && await File(path).exists()) {
      await _saveEvent(File(path), AttachmentType.audio, mime: 'audio/mp4');
    }
  }

  Future<void> _saveEvent(
    File file,
    AttachmentType attachmentType, {
    String? mime,
  }) async {
    setState(() => _busy = true);
    try {
      final events = ref.read(eventRepositoryProvider);
      final eventId = await events.createEventFromFile(
        file: file,
        attachmentType: attachmentType,
        mime: mime,
        defaultEventType: widget.defaultEventType,
      );

      final autoAttached = await events.handlePostCaptureAttach(
        eventId: eventId,
        eventType: widget.defaultEventType,
      );

      if (!mounted) return;

      if (autoAttached) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Attached to last used asset')),
        );
        Navigator.pop(context);
        return;
      }

      final showSheet = await events.shouldShowAttachSheet();
      if (showSheet) {
        final attached = await AttachBottomSheet.show(
          context,
          eventId: eventId,
          defaultEventType: widget.defaultEventType,
        );
        if (mounted) {
          if (attached == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Event attached')),
            );
          }
          Navigator.pop(context);
        }
      } else {
        Navigator.pop(context);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}

class _RecordingDialog extends StatefulWidget {
  const _RecordingDialog({required this.recorder, required this.path});

  final AudioRecorder recorder;
  final String path;

  @override
  State<_RecordingDialog> createState() => _RecordingDialogState();
}

class _RecordingDialogState extends State<_RecordingDialog> {
  bool _recording = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    await widget.recorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: widget.path,
    );
    setState(() => _recording = true);
  }

  Future<void> _stop() async {
    await widget.recorder.stop();
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Recording…'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.mic,
            size: 48,
            color: _recording ? Colors.red : Colors.grey,
          ),
          const SizedBox(height: 16),
          const Text('Tap Stop when finished'),
        ],
      ),
      actions: [
        FilledButton(onPressed: _stop, child: const Text('Stop & save')),
      ],
    );
  }
}

class _CaptureOption extends StatelessWidget {
  const _CaptureOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
  }
}
