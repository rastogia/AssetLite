import 'dart:io';

import 'package:crypto/crypto.dart';

/// Computes SHA-256 hex digest for a local file.
Future<String> sha256File(File file) async {
  final bytes = await file.readAsBytes();
  return sha256.convert(bytes).toString();
}

String sha256Bytes(List<int> bytes) => sha256.convert(bytes).toString();

String localTimezone() => DateTime.now().timeZoneName;
