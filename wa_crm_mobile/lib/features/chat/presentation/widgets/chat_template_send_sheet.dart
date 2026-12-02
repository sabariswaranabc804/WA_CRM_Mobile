import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/presentation/widgets/whatsapp_template_preview.dart';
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
  static const _categories = <FilterOption>[
    FilterOption(name: 'All', value: 'all'),
    FilterOption(name: 'Marketing', value: 'MARKETING'),
    FilterOption(name: 'Utility', value: 'UTILITY'),
    FilterOption(name: 'Auth', value: 'AUTHENTICATION'),
  ];

  List<MessageTemplate> _templates = [];
  bool _loading = true;
  bool _uploadingMedia = false;
  String? _error;
  String _search = '';
  String _category = 'all';

  MessageTemplate? _selectedTemplate;
  final Map<int, TextEditingController> _varControllers = {};
  final TextEditingController _headerMediaUrlController =
      TextEditingController();
  final TextEditingController _headerFilenameController =
      TextEditingController();
  final TextEditingController _headerSampleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadTemplates();
  }

  @override
  void dispose() {
    for (final c in _varControllers.values) {
      c.dispose();
    }
    _headerMediaUrlController.dispose();
    _headerFilenameController.dispose();
    _headerSampleController.dispose();
    super.dispose();
  }

  Future<void> _loadTemplates() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final items = await ref.read(templatesRepositoryProvider).listTemplates(
            channel: 'whatsapp',
            status: 'approved',
          );
      if (!mounted) return;
      setState(() {
        _templates = items.where((t) => t.isApproved).toList();
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e is ApiException
            ? e.message
            : 'Unable to load approved WhatsApp templates.';
        _loading = false;
      });
    }
  }

  void _selectTemplate(MessageTemplate tpl) {
    for (final c in _varControllers.values) {
      c.dispose();
    }
    _varControllers.clear();
    _headerMediaUrlController.clear();
    _headerFilenameController.clear();
    _headerSampleController.text = tpl.headerSample ?? '';

    final indices = tpl.bodyVariableIndices;
    for (var i = 0; i < indices.length; i++) {
      final idx = indices[i];
      final sample = i < tpl.variables.length ? (tpl.variables[i].sample ?? '') : '';
      _varControllers[idx] = TextEditingController(text: sample);
    }

    setState(() => _selectedTemplate = tpl);
  }

  String _renderPreview(MessageTemplate tpl) {
    var result = tpl.bodyText;
    for (final idx in tpl.bodyVariableIndices) {
      final val = _varControllers[idx]?.text.trim() ?? '';
      result = result.replaceAll(
        '{{$idx}}',
        val.isNotEmpty ? val : '{{$idx}}',
      );
    }
    return result;
  }

  MessageTemplate _buildLivePreviewTemplate(MessageTemplate tpl) {
    final indices = tpl.bodyVariableIndices;
    final liveVars = List<TemplateVariable>.generate(indices.length, (i) {
      final idx = indices[i];
      final existing =
          i < tpl.variables.length ? tpl.variables[i].name : 'var_$idx';
      final entered = _varControllers[idx]?.text.trim();
      return TemplateVariable(
        name: existing,
        type: 'text',
        sample: (entered != null && entered.isNotEmpty) ? entered : null,
      );
    });

    final customMedia = _headerMediaUrlController.text.trim();
    final customHeaderSample = _headerSampleController.text.trim();

    return tpl.copyWith(
      variables: liveVars,
      headerSample:
          customHeaderSample.isNotEmpty ? customHeaderSample : tpl.headerSample,
      headerMediaUrl:
          customMedia.isNotEmpty ? customMedia : tpl.headerMediaUrl,
    );
  }

  Future<void> _uploadHeaderMedia(String headerType) async {
    final exts = switch (headerType) {
      'IMAGE' => ['jpg', 'jpeg', 'png'],
      'VIDEO' => ['mp4', '3gp'],
      'DOCUMENT' => ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx', 'txt'],
      _ => <String>[],
    };

    final picked = await FilePicker.pickFile(
      type: exts.isEmpty ? FileType.any : FileType.custom,
      allowedExtensions: exts.isEmpty ? null : exts,
    );
    if (picked == null || picked.path == null || picked.path!.isEmpty || !mounted) {
      return;
    }

    setState(() => _uploadingMedia = true);
    try {
      final res =
          await ref.read(templatesRepositoryProvider).uploadHeaderMedia(
                headerType: headerType,
                fileName: picked.name,
                filePath: picked.path,
              );
      if (!mounted) return;
      _headerMediaUrlController.text = res.url;
      if (headerType == 'DOCUMENT' &&
          _headerFilenameController.text.trim().isEmpty) {
        _headerFilenameController.text = res.fileName ?? picked.name;
      }
      setState(() => _uploadingMedia = false);
      showAppSnack(context, 'Header media uploaded');
    } catch (e) {
      if (!mounted) return;
      setState(() => _uploadingMedia = false);
      showAppSnack(
        context,
        e is ApiException ? e.message : 'Upload failed',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tpl = _selectedTemplate;
    return AppDraggableSheet(
      title: tpl == null ? 'Approved WhatsApp Templates' : 'Preview & Send Template',
      titleIcon: Icons.bookmark_added_rounded,
      builder: (context, scrollController) {
        if (tpl != null) {
          return _buildConfigureView(context, scrollController, tpl);
        }
        return _buildPickerView(context, scrollController);
      },
    );
  }

  Widget _buildPickerView(
    BuildContext context,
    ScrollController scrollController,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);
    final filtered = _templates.where((t) {
      if (_category != 'all' &&
          t.category.toUpperCase() != _category.toUpperCase()) {
        return false;
      }
      if (_search.isEmpty) return true;
      return t.name.toLowerCase().contains(_search) ||
          t.bodyText.toLowerCase().contains(_search) ||
          t.headerText.toLowerCase().contains(_search);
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
          child: Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            decoration: BoxDecoration(
              color: isDark ? AppColors.gray800 : AppColors.slate100,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  size: 20,
                  color: AppColors.subtitle(context),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: TextField(
                    onChanged: (v) =>
                        setState(() => _search = v.trim().toLowerCase()),
                    decoration: const InputDecoration(
                      hintText: 'Search approved templates...',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        AppFilterBar(
          options: _categories,
          selected: _category,
          onSelected: (cat) => setState(() => _category = cat),
        ),
        const SizedBox(height: AppSpacing.xs),
        Expanded(
          child: AppAsyncListView<MessageTemplate>(
            controller: scrollController,
            isLoading: _loading,
            items: filtered,
            error: _error,
            onRetry: _loadTemplates,
            emptyState: const AppEmptyState(
              icon: Icons.bookmark_outline_rounded,
              title: 'No Approved Templates',
              message:
                  'Approved WhatsApp templates will appear here to message contacts anytime.',
            ),
            itemBuilder: (context, item, index) {
              final headerType = item.effectiveHeaderType;
              final varCount = item.parameterCount;
              return AppCard(
                onTap: () => _selectTemplate(item),
                margin: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.xs,
                ),
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                          child: Icon(
                            Icons.chat_rounded,
                            size: 17,
                            color: accent,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.5,
                                ),
                              ),
                              Text(
                                [
                                  item.language.toUpperCase(),
                                  if (item.category.isNotEmpty)
                                    item.category.toUpperCase(),
                                  if (headerType != null) '$headerType header',
                                  if (varCount > 0) '$varCount params',
                                ].join(' • '),
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.subtitle(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: accent,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: AppColors.bubbleOut(context).withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Text(
                        item.renderedBodyPreview.isNotEmpty
                            ? item.renderedBodyPreview
                            : '(Empty template body)',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, height: 1.35),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildConfigureView(
    BuildContext context,
    ScrollController scrollController,
    MessageTemplate tpl,
  ) {
    final headerType = tpl.effectiveHeaderType;
    final isMediaHeader = headerType == 'IMAGE' ||
        headerType == 'DOCUMENT' ||
        headerType == 'VIDEO';
    final indices = tpl.bodyVariableIndices;
    final sampleHeaderUrl = tpl.headerMediaUrl;
    final livePreviewTpl = _buildLivePreviewTemplate(tpl);

    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton.icon(
              onPressed: () => setState(() => _selectedTemplate = null),
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: const Text('All Templates'),
            ),
            if (tpl.category.isNotEmpty) AppBadge(label: tpl.category),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),

        // Authentic WhatsApp Live Preview Card
        WhatsAppTemplatePreview(
          template: livePreviewTpl,
          initiallyExpandedParams: false,
        ),

        const SizedBox(height: AppSpacing.lg),

        if (tpl.headerHasVariable) ...[
          TextField(
            controller: _headerSampleController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Header {{1}} Value',
              hintText: 'Enter header variable text',
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],

        if (indices.isNotEmpty) ...[
          const Text(
            'Template Variables',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < indices.length; i++) ...[
            TextField(
              controller: _varControllers[indices[i]],
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText:
                    'Body {{${indices[i]}}}${i < tpl.variables.length && tpl.variables[i].name.isNotEmpty ? ' (${tpl.variables[i].name})' : ''}',
                hintText: i < tpl.variables.length &&
                        (tpl.variables[i].sample ?? '').isNotEmpty
                    ? 'Sample: ${tpl.variables[i].sample}'
                    : 'Enter value for {{${indices[i]}}}',
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ],

        if (isMediaHeader) ...[
          const Text(
            'Header Media Attachment',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _headerMediaUrlController,
                  onChanged: (_) => setState(() {}),
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: '$headerType URL (optional)',
                    hintText: sampleHeaderUrl?.isNotEmpty == true
                        ? 'Blank uses template sample'
                        : 'https://...',
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              FilledButton.tonalIcon(
                onPressed: _uploadingMedia
                    ? null
                    : () => _uploadHeaderMedia(headerType!),
                icon: _uploadingMedia
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.upload_file_rounded, size: 18),
                label: const Text('Upload'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (headerType == 'DOCUMENT') ...[
            TextField(
              controller: _headerFilenameController,
              decoration: const InputDecoration(
                labelText: 'Document Filename (optional)',
                hintText: 'e.g. brochure.pdf',
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ],

        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: 'Send Template Message',
          icon: Icons.send_rounded,
          onPressed: () {
            final values =
                indices.map((idx) => _varControllers[idx]?.text.trim() ?? '').toList();
            final customUrl = _headerMediaUrlController.text.trim();
            final customFile = _headerFilenameController.text.trim();
            final customHeaderText = _headerSampleController.text.trim();

            final templateParams = <String, dynamic>{
              if (customHeaderText.isNotEmpty) 'header_text': customHeaderText,
              if (customUrl.isNotEmpty) 'header_media_url': customUrl,
              if (customFile.isNotEmpty) 'header_filename': customFile,
            };

            Navigator.of(context).pop(
              SelectedTemplateSendPayload(
                templateId: tpl.id.toString(),
                templateName: tpl.name,
                previewBody: _renderPreview(tpl),
                headerType: headerType,
                headerText: tpl.headerText,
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
