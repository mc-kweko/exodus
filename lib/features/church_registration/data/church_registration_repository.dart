import 'dart:io';
import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

class ChurchRegistrationAttachment {
  const ChurchRegistrationAttachment({
    required this.name,
    this.path,
    this.bytes,
    this.mimeType,
  });

  final String name;
  final String? path;
  final Uint8List? bytes;
  final String? mimeType;

  Future<Uint8List> loadBytes() async {
    if (bytes != null) return bytes!;
    if (path != null) return File(path!).readAsBytes();
    throw StateError('Attachment has no file data');
  }
}

class ChurchRegistrationRepository {
  ChurchRegistrationRepository(this._client);

  final SupabaseClient _client;

  Future<String> submitApplication({
    required Map<String, dynamic> values,
    required Map<String, List<ChurchRegistrationAttachment>> attachments,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('Please sign in before submitting a church application.');
    }

    final response = await _client
        .from('church_registration_applications')
        .insert({
          ...values,
          'created_by': user.id,
          'status': 'pending_review',
          'phase': 2,
        })
        .select('id')
        .single();

    final applicationId = response['id'] as String;

    for (final entry in attachments.entries) {
      for (final attachment in entry.value) {
        final storagePath = _storagePath(
          userId: user.id,
          applicationId: applicationId,
          fileType: entry.key,
          fileName: attachment.name,
        );
        final fileBytes = await attachment.loadBytes();

        await _client.storage.from('church-registration-docs').uploadBinary(
              storagePath,
              fileBytes,
              fileOptions: FileOptions(
                contentType: attachment.mimeType ?? _guessMimeType(attachment.name),
                upsert: true,
              ),
            );

        await _client.from('church_registration_files').insert({
          'application_id': applicationId,
          'file_type': entry.key,
          'bucket_name': 'church-registration-docs',
          'storage_path': storagePath,
          'original_name': attachment.name,
          'mime_type': attachment.mimeType ?? _guessMimeType(attachment.name),
        });
      }
    }

    return applicationId;
  }

  String _storagePath({
    required String userId,
    required String applicationId,
    required String fileType,
    required String fileName,
  }) {
    final safeName = fileName.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return '$userId/$applicationId/$fileType/${timestamp}_$safeName';
  }

  String _guessMimeType(String fileName) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith('.pdf')) return 'application/pdf';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    if (lower.endsWith('.heic')) return 'image/heic';
    return 'application/octet-stream';
  }
}