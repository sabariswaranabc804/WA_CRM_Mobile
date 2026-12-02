import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/network/media_cache.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_thread_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class _CrmDocItem {
  final String id;
  final String name;
  final String? url;
  final String? mimeType;
  final int? sizeBytes;
  final String? createdAt;

  const _CrmDocItem({
    required this.id,
    required this.name,
    this.url,
    this.mimeType,
    this.sizeBytes,
    this.createdAt,
  });
}

class ChatMediaGalleryScreen extends ConsumerStatefulWidget {
  final String conversationId;
  final String contactId;
  final String contactName;

  const ChatMediaGalleryScreen({
    super.key,
    required this.conversationId,
    required this.contactId,
    required this.contactName,
  });

  @override
  ConsumerState<ChatMediaGalleryScreen> createState() =>
      _ChatMediaGalleryScreenState();
}

class _ChatMediaGalleryScreenState
    extends ConsumerState<ChatMediaGalleryScreen> {
  List<_CrmDocItem> _crmDocs = [];
  bool _loadingCrmDocs = true;

  @override
  void initState() {
    super.initState();
    _loadCrmDocs();
  }

  Future<void> _loadCrmDocs() async {
    try {
      final client = ref.read(apiClientProvider);
      final response = await client.getApiConnection(
        url: ApiEndpoints.crmDocuments,
        queryParameters: {'contact_id': widget.contactId, 'limit': 50},
      );
      List<dynamic> raw = const [];
      if (response is Map && response['data'] is List) {
        raw = response['data'] as List;
      } else if (response is Map &&
          response['data'] is Map &&
          response['data']['documents'] is List) {
        raw = response['data']['documents'] as List;
      } else if (response is List) {
        raw = response;
      }

      final docs = <_CrmDocItem>[];
      for (final item in raw) {
        if (item is! Map) continue;
        final map = Map<String, dynamic>.from(item);
        docs.add(
          _CrmDocItem(
            id: map['id']?.toString() ?? '',
            name: (map['file_name'] ??
                    map['filename'] ??
                    map['name'] ??
                    'CRM Document')
                .toString(),
            url: map['url']?.toString() ?? map['file_url']?.toString(),
            mimeType: map['mime_type']?.toString(),
            sizeBytes: int.tryParse(map['file_size']?.toString() ?? ''),
            createdAt: map['created_at']?.toString(),
          ),
        );
      }

      if (!mounted) return;
      setState(() {
        _crmDocs = docs;
        _loadingCrmDocs = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loadingCrmDocs = false);
    }
  }

  Future<void> _openOrShareChatDoc(
    ChatThreadEntry entry, {
    required bool share,
  }) async {
    String? path = entry.localFilePath;
    if (path == null || !File(path).existsSync()) {
      final mediaEntry = ref.read(mediaCacheProvider)[entry.id];
      final filename = mediaEntry?.fileName ??
          entry.mediaFilename ??
          'document_${entry.id}.pdf';
      final direct = entry.mediaDirectUrl;
      path = await ref.read(mediaCacheProvider.notifier).ensureLocalFile(
            entry.id,
            fileName: filename,
            fallbackUrls: [if (direct != null && direct.isNotEmpty) direct],
          );
    }
    if (!mounted) return;
    if (path == null) {
      showAppSnack(context, 'Unable to download document', isError: true);
      return;
    }

    if (share) {
      await SharePlus.instance.share(
        ShareParams(files: [XFile(path)], text: entry.mediaFilename),
      );
    } else {
      await OpenFilex.open(path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final threadState =
        ref.watch(chatThreadControllerProvider(widget.conversationId));
    final entries = threadState.entries;

    final mediaEntries = entries
        .where(
          (e) =>
              !e.isNote &&
              (e.contentType.toLowerCase() == 'image' ||
                  e.contentType.toLowerCase() == 'video'),
        )
        .toList()
        .reversed
        .toList();

    final docEntries = entries
        .where((e) => !e.isNote && e.contentType.toLowerCase() == 'document')
        .toList()
        .reversed
        .toList();

    final linkItems = _extractLinks(entries);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.background(context),
        appBar: AppBar(
          backgroundColor: AppColors.surface(context),
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          title: Text(
            widget.contactName,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          bottom: TabBar(
            indicatorColor: AppColors.accent(context),
            labelColor: AppColors.accent(context),
            unselectedLabelColor: AppColors.subtitle(context),
            tabs: [
              Tab(text: 'Media (${mediaEntries.length})'),
              Tab(text: 'Docs (${docEntries.length + _crmDocs.length})'),
              Tab(text: 'Links (${linkItems.length})'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildMediaTab(mediaEntries),
            _buildDocsTab(docEntries),
            _buildLinksTab(linkItems),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaTab(List<ChatThreadEntry> items) {
    if (items.isEmpty) {
      return const AppEmptyState(
        icon: Icons.photo_library_outlined,
        title: 'No media yet',
        message: 'Photos and videos exchanged in this chat will appear here.',
      );
    }

    final cache = ref.watch(mediaCacheProvider);

    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.sm),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isVideo = item.contentType.toLowerCase() == 'video';
        final mediaEntry = cache[item.id];
        final localPath = item.localFilePath;

        Widget thumb;
        if (!isVideo && localPath != null && File(localPath).existsSync()) {
          thumb = Image.file(File(localPath), fit: BoxFit.cover);
        } else if (!isVideo && mediaEntry?.hasBytes == true) {
          thumb = Image.memory(mediaEntry!.bytes!, fit: BoxFit.cover);
        } else {
          if (!isVideo && mediaEntry == null && !item.isOptimistic) {
            Future.microtask(() {
              if (!mounted) return;
              final direct = item.mediaDirectUrl;
              ref.read(mediaCacheProvider.notifier).fetchMedia(
                    item.id,
                    fallbackUrls: [
                      if (direct != null && direct.isNotEmpty) direct,
                    ],
                  );
            });
          }
          thumb = Container(
            color: AppColors.slate100,
            child: Icon(
              isVideo ? Icons.videocam_rounded : Icons.image_outlined,
              size: 30,
              color: AppColors.subtitle(context),
            ),
          );
        }

        return InkWell(
          onTap: () async {
            if (!isVideo && mediaEntry?.hasBytes == true) {
              showDialog<void>(
                context: context,
                builder: (_) => Dialog(
                  backgroundColor: Colors.black,
                  insetPadding: EdgeInsets.zero,
                  child: Stack(
                    children: [
                      Center(
                        child: InteractiveViewer(
                          child: Image.memory(
                            mediaEntry!.bytes!,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 36,
                        right: 16,
                        child: IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ],
                  ),
                ),
              );
              return;
            }
            final path = localPath ??
                await ref.read(mediaCacheProvider.notifier).ensureLocalFile(
                      item.id,
                      fileName: item.mediaFilename ??
                          (isVideo ? 'video_${item.id}.mp4' : 'img_${item.id}.jpg'),
                      fallbackUrls: [
                        if (item.mediaDirectUrl != null &&
                            item.mediaDirectUrl!.isNotEmpty)
                          item.mediaDirectUrl!,
                      ],
                    );
            if (path != null) {
              await OpenFilex.open(path);
            }
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: Stack(
              fit: StackFit.expand,
              children: [
                thumb,
                if (isVideo)
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Icon(
                        Icons.play_circle_filled_rounded,
                        color: Colors.white.withValues(alpha: 0.9),
                        size: 24,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDocsTab(List<ChatThreadEntry> docEntries) {
    if (docEntries.isEmpty && _crmDocs.isEmpty && !_loadingCrmDocs) {
      return const AppEmptyState(
        icon: Icons.insert_drive_file_outlined,
        title: 'No documents yet',
        message: 'PDFs, Word, Excel, and other shared files will appear here.',
      );
    }

    final cache = ref.watch(mediaCacheProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        if (docEntries.isNotEmpty) ...[
          Text(
            'CHAT DOCUMENTS (${docEntries.length})',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.subtitle(context),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ...docEntries.map((entry) {
            final meta = cache[entry.id];
            final name = meta?.fileName ?? entry.mediaFilename ?? 'Document';
            final ext =
                name.contains('.') ? name.split('.').last.toUpperCase() : 'FILE';
            final dt = entry.createdAt != null
                ? DateTime.tryParse(entry.createdAt!)?.toLocal()
                : null;

            return AppCard(
              onTap: () => _openOrShareChatDoc(entry, share: false),
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                children: [
                  _extBadge(ext),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          [
                            if (meta?.fileSize != null)
                              _formatSize(meta!.fileSize!),
                            if (dt != null) chatListTimestamp(dt),
                          ].join(' • '),
                          style: TextStyle(
                            fontSize: 11.5,
                            color: AppColors.subtitle(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Share document',
                    icon: const Icon(Icons.share_outlined, size: 20),
                    onPressed: () => _openOrShareChatDoc(entry, share: true),
                  ),
                  IconButton(
                    tooltip: 'Open document',
                    icon: Icon(
                      Icons.open_in_new_rounded,
                      size: 20,
                      color: AppColors.accent(context),
                    ),
                    onPressed: () => _openOrShareChatDoc(entry, share: false),
                  ),
                ],
              ),
            );
          }),
        ],
        if (_loadingCrmDocs)
          const Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: AppLoader(),
          )
        else if (_crmDocs.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            'CRM DOCUMENTS (${_crmDocs.length})',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.subtitle(context),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ..._crmDocs.map((doc) {
            final ext = doc.name.contains('.')
                ? doc.name.split('.').last.toUpperCase()
                : 'DOC';
            return AppCard(
              onTap: doc.url != null && doc.url!.isNotEmpty
                  ? () => launchUrl(
                        Uri.parse(doc.url!),
                        mode: LaunchMode.externalApplication,
                      )
                  : null,
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                children: [
                  _extBadge(ext),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doc.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        if (doc.sizeBytes != null)
                          Text(
                            _formatSize(doc.sizeBytes!),
                            style: TextStyle(
                              fontSize: 11.5,
                              color: AppColors.subtitle(context),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (doc.url != null && doc.url!.isNotEmpty)
                    Icon(
                      Icons.open_in_new_rounded,
                      size: 20,
                      color: AppColors.accent(context),
                    ),
                ],
              ),
            );
          }),
        ],
      ],
    );
  }

  Widget _buildLinksTab(List<({String url, String preview, DateTime? dt})> links) {
    if (links.isEmpty) {
      return const AppEmptyState(
        icon: Icons.link_rounded,
        title: 'No links shared',
        message: 'URLs shared in this conversation will appear here.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: links.length,
      itemBuilder: (context, index) {
        final item = links[index];
        final uri = Uri.tryParse(item.url);
        return AppCard(
          onTap: () {
            if (uri != null) {
              launchUrl(uri, mode: LaunchMode.externalApplication);
            }
          },
          margin: const EdgeInsets.only(bottom: AppSpacing.sm),
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.info.withValues(alpha: 0.14),
                child: const Icon(Icons.link_rounded, color: AppColors.info),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.url,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.info,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.preview,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<({String url, String preview, DateTime? dt})> _extractLinks(
    List<ChatThreadEntry> entries,
  ) {
    final urlRegex = RegExp(r'https?://[^\s<>"\]\)]+', caseSensitive: false);
    final results = <({String url, String preview, DateTime? dt})>[];
    for (final e in entries.reversed) {
      final text = e.displayBody;
      for (final m in urlRegex.allMatches(text)) {
        final url = m.group(0);
        if (url != null) {
          results.add((
            url: url,
            preview: text.replaceAll('\n', ' '),
            dt: e.createdAt != null
                ? DateTime.tryParse(e.createdAt!)?.toLocal()
                : null,
          ));
        }
      }
    }
    return results;
  }

  Widget _extBadge(String ext) {
    final color = switch (ext) {
      'PDF' => AppColors.danger,
      'DOC' || 'DOCX' => AppColors.info,
      'XLS' || 'XLSX' || 'CSV' => AppColors.success,
      'PPT' || 'PPTX' => AppColors.warning,
      _ => AppColors.accent(context),
    };
    return Container(
      width: 40,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Text(
        ext.length > 4 ? ext.substring(0, 4) : ext,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }

  String _formatSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    final kb = bytes / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
    return '${(kb / 1024).toStringAsFixed(1)} MB';
  }
}
