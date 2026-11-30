import 'dart:io';

import 'package:file_compression_plus/file_compression_plus.dart';
import 'package:path/path.dart' as p;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/api/data_response.dart';
import '../../../core/utils/error_log.dart';
import '../model/document.dart';

class DocumentRepo {
  final SupabaseClient _client = Supabase.instance.client;

  static const String _bucket = 'documents';

  Future<DataResponse<Document>> uploadDocument({
    required File file,
    required String folder,
  }) async {
    try {
      final extension = p.extension(file.path).toLowerCase();

      if (!['.pdf', '.jpg', '.jpeg', '.png'].contains(extension)) {
        return DataResponse(error: 'Unsupported file format');
      }

      final compressed = await FileCompressor.compress(file: file);

      final fileName =
          '${_client.auth.currentUser!.id}_'
          '${DateTime.now().microsecondsSinceEpoch}$extension';

      final storagePath = '$folder/$fileName';

      final contentType = switch (extension) {
        '.pdf' => 'application/pdf',
        '.png' => 'image/png',
        '.jpg' || '.jpeg' => 'image/jpeg',
        _ => 'application/octet-stream',
      };

      final uploadedPath = await _client.storage
          .from(_bucket)
          .upload(
            storagePath,
            compressed.file,
            fileOptions: FileOptions(
              contentType: contentType,
              cacheControl: '3600',
              upsert: false,
            ),
          );

      return DataResponse(
        data: Document(
          name: p.basename(file.path),
          path: uploadedPath,
          size: await compressed.file.length(),
          contentType: contentType,
          createdAt: DateTime.now(),
        ),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('DocumentRepo.uploadDocument', e, stack),
      );
    }
  }

  Future<DataResponse<String>> getDocumentUrl({required String path}) async {
    try {
      final url = await _client.storage
          .from(_bucket)
          .createSignedUrl(path, 300);

      return DataResponse(data: url);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('DocumentRepo.getDocumentUrl', e, stack),
      );
    }
  }
}
