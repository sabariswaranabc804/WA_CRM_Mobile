import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class SelectedTemplateSendPayload {
  final String templateId;
  final String templateName;
  final String previewBody;
  final String? headerType;
  final String? headerText;
  final String? headerMediaUrl;
  final List<String> bodyValues;
  final Map<String, dynamic>? templateParams;

  const SelectedTemplateSendPayload({
    required this.templateId,
    required this.templateName,
    required this.previewBody,
    this.headerType,
    this.headerText,
    this.headerMediaUrl,
    this.bodyValues = const [],
    this.templateParams,
  });
}

class ChatTemplateSendSheet extends ConsumerStatefulWidget {
  const ChatTemplateSendSheet({super.key});

  @override
  ConsumerState<ChatTemplateSendSheet> createState() =>
      _ChatTemplateSendSheetState();
}

class _ChatTemplateSendSheetState extends ConsumerState<ChatTemplateSendSheet> {
  List<Map<String, dynamic>> _templates = [];
  bool _loading = true;
  String? _error;
  String _search = '';

  Map<String, dynamic>? _selectedTemplate;
  final List<TextEditingController> _varControllers = [];
  final TextEditingController _headerMediaUrlController =
      TextEditingController();
  final TextEditingController _headerFilenameController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadTemplates();
  }

  @override
  void dispose() {
    for (final c in _varControllers) {
      c.dispose();
    }
    _headerMediaUrlController.dispose();
    _headerFilenameController.dispose();
    super.dispose();
  }

  Future<void> _loadTemplates() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final client = ref.read(apiClientProvider);
      final response = await client.getApiConnection(
        url: ApiEndpoints.templates,
        queryParameters: {'channel': 'whatsapp', 'status': 'approved'},
      );

      List<dynamic> rawList = [];
      if (response is Map && response['data'] is List) {
        rawList = response['data'] as List<dynamic>;
      } else if (response is List) {
        rawList = response;
      }

      final templates = rawList
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .where((t) {
            final status = t['status']?.toString().toUpperCase();
            return status == 'APPROVED';
          })
          .toList();

      if (!mounted) return;
      setState(() {
        _templates = templates;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Unable to load approved templates.';
        _loading = false;
      });
    }
  }

  void _selectTemplate(Map<String, dynamic> tpl) {
    for (final c in _varControllers) {
      c.dispose();
    }
    _varControllers.clear();
    _headerMediaUrlController.clear();
    _headerFilenameController.clear();

    final body = tpl['body']?.toString() ?? '';
    final matches = RegExp(r'\{\{(\d+)\}\}').allMatches(body);
    final maxVar = matches.fold<int>(0, (prev, m) {
      final numVal = int.tryParse(m.group(1) ?? '0') ?? 0;
      return numVal > prev ? numVal : prev;
    });

    final sampleVars = tpl['variables'];
    for (int i = 0; i < maxVar; i++) {
      String sample = '';
      if (sampleVars is List && i < sampleVars.length) {
        final v = sampleVars[i];
        if (v is Map && v['sample'] != null) {
          sample = v['sample'].toString();
        }
      }
      _varControllers.add(TextEditingController(text: sample));
    }

    setState(() {
      _selectedTemplate = tpl;
    });
  }

  String _renderPreview(String rawBody) {
    var result = rawBody;
    for (int i = 0; i < _varControllers.length; i++) {
      final value = _varControllers[i].text.trim();
      result = result.replaceAll(
        '{{${i + 1}}}',
        value.isNotEmpty ? value : '{{${i + 1}}}',
      );
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final tpl = _selectedTemplate;
    return AppDraggableSheet(
      title: tpl == null ? 'Approved Templates' : 'Preview & Send Template',
      titleIcon: Icons.bookmark_added_rounded,
      builder: (context, scrollController) {
        if (tpl != null) {
          return _buildTemplateConfigureView(context, scrollController, tpl);
        }

        final filtered = _search.isEmpty
            ? _templates
            : _templates.where((t) {
                final name = t['name']?.toString().toLowerCase() ?? '';
                final body = t['body']?.toString().toLowerCase() ?? '';
                return name.contains(_search) || body.contains(_search);
              }).toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.xs,
              ),
              child: TextField(
                onChanged: (v) => setState(() => _search = v.trim().toLowerCase()),
                decoration: InputDecoration(
                  hintText: 'Search templates...',
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              ),
            ),
            Expanded(
              child: AppAsyncListView<Map<String, dynamic>>(
                controller: scrollController,
                isLoading: _loading,
                items: filtered,
                error: _error,
                onRetry: _loadTemplates,
                emptyState: const AppEmptyState(
                  icon: Icons.bookmark_outline_rounded,
                  title: 'No Approved Templates',
                  message:
                      'Approved WhatsApp templates will appear here so you can re-open a 24h window.',
                ),
                itemBuilder: (context, item, index) {
                  final name = item['name']?.toString() ?? 'Template';
                  final body = item['body']?.toString() ?? '';
                  final category = item['category']?.toString() ?? 'MARKETING';
                  final lang = item['language']?.toString() ?? 'en';
                  final headerType = item['header_type']?.toString().toUpperCase();

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.xs,
                    ),
                    child: ListTile(
                      title: Row(
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                          AppBadge(
                            label: category,
                            color: AppColors.accent(context),
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                lang.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.subtitle(context),
                                ),
                              ),
                              if (headerType != null &&
                                  headerType.isNotEmpty &&
                                  headerType != 'NONE') ...[
                                const SizedBox(width: 8),
                                Text(
                                  '• $headerType header',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.accent(context),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            body,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.subtitle(context),
                            ),
                          ),
                        ],
                      ),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.accent(context),
                      ),
                      onTap: () => _selectTemplate(item),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTemplateConfigureView(
    BuildContext context,
    ScrollController scrollController,
    Map<String, dynamic> tpl,
  ) {
    final body = tpl['body']?.toString() ?? '';
    final headerType = tpl['header_type']?.toString().toUpperCase();
    final headerText = tpl['header_text']?.toString();
    final footerText = tpl['footer_text']?.toString();
    final sampleHeaderUrl = tpl['header_media_url']?.toString();
    final buttons = tpl['buttons'] is List ? tpl['buttons'] as List : const [];
    final isMediaHeader = headerType == 'IMAGE' ||
        headerType == 'DOCUMENT' ||
        headerType == 'VIDEO';

    final effectiveHeaderUrl = _headerMediaUrlController.text.trim().isNotEmpty
        ? _headerMediaUrlController.text.trim()
        : sampleHeaderUrl;

    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => setState(() => _selectedTemplate = null),
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: const Text('Back to templates'),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),

        // Live WhatsApp Bubble Preview
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.bubbleOut(context),
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.border(context)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isMediaHeader)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        headerType == 'IMAGE'
                            ? Icons.image_rounded
                            : (headerType == 'VIDEO'
                                ? Icons.videocam_rounded
                                : Icons.description_rounded),
                        size: 20,
                        color: AppColors.accent(context),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          effectiveHeaderUrl != null &&
                                  effectiveHeaderUrl.isNotEmpty
                              ? '${headerType!} Header Attached'
                              : '${headerType!} Header (uses sample if blank)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              if (headerText != null && headerText.trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    headerText,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              Text(
                _renderPreview(body),
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
              if (footerText != null && footerText.trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    footerText,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.subtitle(context),
                    ),
                  ),
                ),
              if (buttons.isNotEmpty) ...[
                const Divider(height: 16),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: buttons.whereType<Map>().map((b) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        border: Border.all(color: AppColors.accent(context)),
                      ),
                      child: Text(
                        b['text']?.toString() ?? 'Button',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.accent(context),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        // Body Variables {{1}}..{{n}}
        for (int i = 0; i < _varControllers.length; i++) ...[
          TextField(
            controller: _varControllers[i],
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: 'Body {{${i + 1}}}',
              hintText: 'Enter value for {{${i + 1}}}',
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],

        // Optional Header Media URL + Filename Inputs
        if (isMediaHeader) ...[
          TextField(
            controller: _headerMediaUrlController,
            onChanged: (_) => setState(() {}),
            keyboardType: TextInputType.url,
            decoration: InputDecoration(
              labelText: headerType == 'IMAGE'
                  ? 'Header Image URL (optional)'
                  : (headerType == 'VIDEO'
                      ? 'Header Video URL (optional)'
                      : 'Header Document URL (optional)'),
              hintText: sampleHeaderUrl?.isNotEmpty == true
                  ? 'Leave blank to use template sample media'
                  : 'https://...',
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (headerType == 'DOCUMENT') ...[
            TextField(
              controller: _headerFilenameController,
              decoration: const InputDecoration(
                labelText: 'Document Filename (optional)',
                hintText: 'e.g. invoice.pdf',
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ],

        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: 'Send Template',
          icon: Icons.send_rounded,
          onPressed: () {
            final values = _varControllers.map((c) => c.text.trim()).toList();
            final customUrl = _headerMediaUrlController.text.trim();
            final customFile = _headerFilenameController.text.trim();

            final templateParams = <String, dynamic>{
              if (customUrl.isNotEmpty) 'header_media_url': customUrl,
              if (customFile.isNotEmpty) 'header_filename': customFile,
            };

            Navigator.of(context).pop(
              SelectedTemplateSendPayload(
                templateId: tpl['id'].toString(),
                templateName: tpl['name']?.toString() ?? 'Template',
                previewBody: _renderPreview(body),
                headerType: headerType,
                headerText: headerText,
                headerMediaUrl:
                    customUrl.isNotEmpty ? customUrl : sampleHeaderUrl,
                bodyValues: values,
                templateParams:
                    templateParams.isNotEmpty ? templateParams : null,
              ),
            );
          },
        ),
      ],
    );
  }
}
