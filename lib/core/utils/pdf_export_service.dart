import 'dart:io';

import 'package:intl/intl.dart';
import 'package:open_filex/open_filex.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../constants/app_constants.dart';
import '../database/app_database.dart';

/// Exports an asset timeline to PDF and opens the system share/print sheet.
class PdfExportService {
  static Future<void> exportAssetTimeline({
    required Asset asset,
    required List<Event> events,
    required Future<Attachment?> Function(String eventId) getAttachment,
  }) async {
    final dateFmt = DateFormat.yMMMd().add_jm();
    final doc = pw.Document();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Text(
              '${asset.displayName} — Timeline',
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Text('Exported ${dateFmt.format(DateTime.now())}'),
          pw.SizedBox(height: 16),
          if (events.isEmpty)
            pw.Text('No events linked to this asset.')
          else
            ...events.map((event) {
              final type = event.eventType != null
                  ? EventType.values.byName(event.eventType!).label
                  : 'Activity';
              return pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 12),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(type, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text(dateFmt.format(
                      DateTime.fromMillisecondsSinceEpoch(event.createdTs),
                    )),
                    if (event.timezone.isNotEmpty)
                      pw.Text('TZ: ${event.timezone}', style: const pw.TextStyle(fontSize: 10)),
                  ],
                ),
              );
            }),
        ],
      ),
    );

    final bytes = await doc.save();
    await Printing.sharePdf(
      bytes: bytes,
      filename: '${asset.displayName.replaceAll(' ', '_')}_timeline.pdf',
    );
  }

  /// Opens attachment in appropriate viewer (image fullscreen handled by caller).
  static Future<void> openAttachment(Attachment attachment) async {
    final file = File(attachment.localPath);
    if (!await file.exists()) return;
    await OpenFilex.open(attachment.localPath);
  }

  static bool isImageAttachment(Attachment attachment) {
    final mime = attachment.mime.toLowerCase();
    final type = attachment.type.toLowerCase();
    return mime.startsWith('image/') ||
        type == AttachmentType.photo.name ||
        type == AttachmentType.screenshot.name;
  }

  static bool isAudioAttachment(Attachment attachment) {
    return attachment.type == AttachmentType.audio.name ||
        attachment.mime.startsWith('audio/');
  }

  static bool isPdfAttachment(Attachment attachment) {
    return attachment.mime == 'application/pdf' ||
        attachment.type == AttachmentType.file.name &&
            attachment.localPath.toLowerCase().endsWith('.pdf');
  }
}
