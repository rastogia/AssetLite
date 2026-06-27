import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// Manages local attachment and thumbnail storage under app documents.
class FileStorage {
  FileStorage(this._root);

  final Directory _root;

  static Future<FileStorage> create() async {
    final docs = await getApplicationDocumentsDirectory();
    final root = Directory(p.join(docs.path, 'assetlite_files'));
    if (!await root.exists()) {
      await root.create(recursive: true);
    }
    return FileStorage(root);
  }

  Directory get attachmentsDir {
    final dir = Directory(p.join(_root.path, 'attachments'));
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }
    return dir;
  }

  Directory get thumbnailsDir {
    final dir = Directory(p.join(_root.path, 'thumbnails'));
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }
    return dir;
  }

  /// Copies [source] into managed storage and returns the new path.
  Future<String> persistAttachment(File source, {String? extension}) async {
    final ext = extension ?? p.extension(source.path);
    final name = '${_uuid.v4()}$ext';
    final dest = File(p.join(attachmentsDir.path, name));
    await source.copy(dest.path);
    return dest.path;
  }

  Future<String> persistThumbnail(File source) async {
    final ext = p.extension(source.path);
    final name = '${_uuid.v4()}$ext';
    final dest = File(p.join(thumbnailsDir.path, name));
    await source.copy(dest.path);
    return dest.path;
  }

  Future<void> deleteFile(String? path) async {
    if (path == null || path.isEmpty) return;
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<void> deleteAll() async {
    if (await _root.exists()) {
      await _root.delete(recursive: true);
    }
    await _root.create(recursive: true);
  }
}
