import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/documents/data/crm_documents_repository.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Shared helper to view (inline open) or download/share a CRM document file.
class CrmDocumentFileActions {
  CrmDocumentFileActions._();

  static String _safeFileName(CrmDocumentItem doc) {
    final base = doc.name.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    if (base.contains('.')) return base;
    final mime = (doc.mimeType ?? '').toLowerCase();
    if (mime.contains('pdf')) return '$base.pdf';
    if (mime.contains('png')) return '$base.png';
    if (mime.contains('jpeg') || mime.contains('jpg')) return '$base.jpg';
    if (mime.contains('webp')) return '$base.webp';
    if (mime.contains('csv')) return '$base.csv';
    if (mime.contains('text')) return '$base.txt';
    if (mime.contains('sheet') || mime.contains('excel')) return '$base.xlsx';
    if (mime.contains('word')) return '$base.docx';
    return base;
  }

  static Future<File> _saveTemp(
    WidgetRef ref,
    CrmDocumentItem doc, {
    required bool inline,
  }) async {
    final bytes = await ref
        .read(crmDocumentsRepositoryProvider)
        .fetchDocumentBytes(doc.id, inline: inline);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/${_safeFileName(doc)}');
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  static Future<void> view(
    BuildContext context,
    WidgetRef ref,
    CrmDocumentItem doc,
  ) async {
    try {
      showAppSnack(context, 'Opening ${doc.name}…');
      final file = await _saveTemp(ref, doc, inline: true);
      final result = await OpenFilex.open(file.path);
      if (result.type != ResultType.done && context.mounted) {
        showAppSnack(
          context,
          result.message.isNotEmpty
              ? result.message
              : 'Could not open this file type.',
          isError: true,
        );
      }
    } catch (e) {
      if (context.mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  static Future<void> download(
    BuildContext context,
    WidgetRef ref,
    CrmDocumentItem doc,
  ) async {
    try {
      showAppSnack(context, 'Downloading ${doc.name}…');
      final file = await _saveTemp(ref, doc, inline: false);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: doc.mimeType)],
          subject: doc.name,
        ),
      );
    } catch (e) {
      if (context.mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }
}
