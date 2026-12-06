import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Writes export files to the temp directory and opens the system share sheet.
abstract class ExportService {
  Future<void> shareCsv(String fileName, String csv, {String? subject});
  Future<void> sharePdf(String fileName, List<int> bytes, {String? subject});
}

class ShareSheetExportService implements ExportService {
  @override
  Future<void> shareCsv(String fileName, String csv, {String? subject}) =>
      _share(fileName, utf8.encode(csv), 'text/csv', subject);

  @override
  Future<void> sharePdf(String fileName, List<int> bytes, {String? subject}) =>
      _share(fileName, bytes, 'application/pdf', subject);

  Future<void> _share(
    String fileName,
    List<int> bytes,
    String mime,
    String? subject,
  ) async {
    final safe = fileName.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    if (kIsWeb) {
      // No file system on the web: share (download) from memory.
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              Uint8List.fromList(bytes),
              name: safe,
              mimeType: mime,
            ),
          ],
          fileNameOverrides: [safe],
          subject: subject,
          title: subject,
        ),
      );
      return;
    }
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$safe');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: mime)],
        subject: subject,
        title: subject,
      ),
    );
  }
}

/// Records exports instead of sharing (tests).
class RecordingExportService implements ExportService {
  final exports = <(String name, int bytes)>[];

  @override
  Future<void> shareCsv(String fileName, String csv, {String? subject}) async =>
      exports.add((fileName, csv.length));

  @override
  Future<void> sharePdf(
    String fileName,
    List<int> bytes, {
    String? subject,
  }) async => exports.add((fileName, bytes.length));
}
