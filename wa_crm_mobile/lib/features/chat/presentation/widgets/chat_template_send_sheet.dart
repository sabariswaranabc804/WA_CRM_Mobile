import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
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

  final TextEditingController _searchController = TextEditingController();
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
    _searchController.dispose();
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
      final items = await ref
          .read(templatesRepositoryProvider)
          .listTemplates(channel: 'whatsapp', status: 'approved');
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
      final sample = i < tpl.variables.length
          ? (tpl.variables[i].sample ?? '')
          : '';
      _varControllers[idx] = TextEditingController(text: sample);
    }

    setState(() => _selectedTemplate = tpl);
  }

  String _renderPreviewText(MessageTemplate tpl) {
    var result = tpl.bodyText;
    for (final idx in tpl.bodyVariableIndices) {
      final val = _varControllers[idx]?.text.trim() ?? '';
      result = result.replaceAll('{{$idx}}', val.isNotEmpty ? val : '{{$idx}}');
    }
    return result;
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
    if (picked == null ||
        picked.path == null ||
        picked.path!.isEmpty ||
        !mounted) {
      return;
    }

    setState(() => _uploadingMedia = true);
    try {
      final res = await ref
          .read(templatesRepositoryProvider)
          .uploadHeaderMedia(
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
      title: tpl == null ? 'WhatsApp Templates' : 'Customize & Send',
      titleIcon: Icons.bookmark_added_rounded,
      
      initialSize: 0.60,
      maxSize: 0.80,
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
    final primaryText = isDark ? Colors.white : AppColors.slate900;
    final canvasBg = isDark ? AppColors.gray950 : AppColors.slate50;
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: AppColors.surface(context),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.xs,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 44,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                        ),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.gray800 : AppColors.slate100,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          border: Border.all(
                            color: AppColors.border(context)
                                .withValues(alpha: 0.6),
                          ),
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
                                controller: _searchController,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: primaryText,
                                ),
                                onChanged: (v) => setState(
                                  () => _search = v.trim().toLowerCase(),
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Search approved templates...',
                                  hintStyle: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.subtitle(context),
                                  ),
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  filled: false,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                            if (_searchController.text.isNotEmpty)
                              GestureDetector(
                                onTap: () {
                                  _searchController.clear();
                                  setState(() => _search = '');
                                },
                                child: Icon(
                                  Icons.close_rounded,
                                  size: 18,
                                  color: AppColors.subtitle(context),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    IconButton(
                      tooltip: 'Refresh templates',
                      onPressed: _loadTemplates,
                      icon: Icon(Icons.sync_rounded, color: accent),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              AppFilterBar(
                options: _categories,
                selected: _category,
                onSelected: (cat) => setState(() => _category = cat),
              ),
              const SizedBox(height: AppSpacing.xs),
            ],
          ),
        ),
        Divider(height: 1, color: AppColors.border(context)),
        Expanded(
          child: Container(
            color: canvasBg,
            child: AppAsyncListView<MessageTemplate>(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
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
              itemBuilder: (context, item, index) => _ModernTemplateCard(
                template: item,
                onTap: () => _selectTemplate(item),
              ),
            ),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);
    final primaryText = isDark ? Colors.white : AppColors.slate900;
    final canvasBg = isDark ? AppColors.gray950 : AppColors.slate50;
    final bubbleText = isDark ? Colors.white : AppColors.slate900;
    final bubbleMuted = isDark
        ? Colors.white.withValues(alpha: 0.72)
        : AppColors.slate700;
    final previewAccent = isDark ? AppColors.primary300 : AppColors.primary700;
    final headerType = tpl.effectiveHeaderType;
    final isMediaHeader =
        headerType == 'IMAGE' ||
        headerType == 'DOCUMENT' ||
        headerType == 'VIDEO';
    final indices = tpl.bodyVariableIndices;
    final sampleHeaderUrl = tpl.headerMediaUrl;
    final effectiveMediaUrl = _headerMediaUrlController.text.trim().isNotEmpty
        ? _headerMediaUrlController.text.trim()
        : (sampleHeaderUrl ?? '');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Opaque Sub-header Bar with clear readable template heading
        Container(
          color: AppColors.surface(context),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.sm,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextButton.icon(
                onPressed: () => setState(() => _selectedTemplate = null),
                style: TextButton.styleFrom(
                  foregroundColor: accent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 6,
                  ),
                ),
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text(
                  'Back',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      tpl.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.25,
                        color: primaryText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        tpl.language.toUpperCase(),
                        ?headerType,
                        if (indices.isNotEmpty)
                          '${indices.length} var${indices.length == 1 ? '' : 's'}',
                      ].join(' • '),
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  ],
                ),
              ),
              if (tpl.category.isNotEmpty) ...[
                const SizedBox(width: AppSpacing.sm),
                _CategoryChip(category: tpl.category),
              ],
            ],
          ),
        ),
        Divider(height: 1, color: AppColors.border(context)),

        Expanded(
          child: Container(
            color: canvasBg,
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              children: [
                // Clean WhatsApp Chat Preview Canvas
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.chatBackground(context),
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                    border: Border.all(color: AppColors.border(context)),
                  ),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 320),
                      child: Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: AppColors.bubbleOut(context),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(AppRadius.lg),
                            topRight: Radius.circular(3),
                            bottomLeft: Radius.circular(AppRadius.lg),
                            bottomRight: Radius.circular(AppRadius.lg),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (headerType == 'IMAGE')
                                    _PreviewImageBanner(
                                      url: effectiveMediaUrl,
                                      isDark: isDark,
                                    )
                                  else if (headerType == 'VIDEO' ||
                                      headerType == 'DOCUMENT')
                                    _PreviewFileBanner(
                                      type: headerType!,
                                      filename:
                                          _headerFilenameController.text
                                              .trim()
                                              .isNotEmpty
                                          ? _headerFilenameController.text.trim()
                                          : tpl.headerMediaFilename,
                                      isDark: isDark,
                                    )
                                  else if (headerType == 'TEXT' &&
                                      tpl.headerText.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 6),
                                      child: Text(
                                        tpl.headerHasVariable &&
                                                _headerSampleController.text
                                                    .trim()
                                                    .isNotEmpty
                                            ? tpl.headerText.replaceAll(
                                                '{{1}}',
                                                _headerSampleController.text
                                                    .trim(),
                                              )
                                            : tpl.headerText,
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          height: 1.3,
                                          color: bubbleText,
                                        ),
                                      ),
                                    ),
                                  _HighlightedTemplateText(
                                    rawBody: tpl.bodyText,
                                    values: {
                                      for (final idx in indices)
                                        idx:
                                            _varControllers[idx]?.text.trim() ??
                                            '',
                                    },
                                    textColor: bubbleText,
                                    accent: previewAccent,
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      if (tpl.footerText.isNotEmpty)
                                        Expanded(
                                          child: Text(
                                            tpl.footerText,
                                            style: TextStyle(
                                              fontSize: 11.5,
                                              color: bubbleMuted,
                                            ),
                                          ),
                                        )
                                      else
                                        const Spacer(),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            '10:30',
                                            style: TextStyle(
                                              fontSize: 10.5,
                                              color: bubbleMuted,
                                            ),
                                          ),
                                          const SizedBox(width: 3),
                                          const Icon(
                                            Icons.done_all_rounded,
                                            size: 14,
                                            color: AppColors.tick,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            if (tpl.effectiveButtons.isNotEmpty)
                              ...tpl.effectiveButtons.map(
                                (btn) => Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 9,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                        color: isDark
                                            ? Colors.white
                                                .withValues(alpha: 0.14)
                                            : Colors.black
                                                .withValues(alpha: 0.08),
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        _btnIcon(btn.upperType),
                                        size: 15,
                                        color: previewAccent,
                                      ),
                                      const SizedBox(width: 6),
                                      Flexible(
                                        child: Text(
                                          btn.text.isNotEmpty
                                              ? btn.text
                                              : btn.upperType,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: previewAccent,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                if (tpl.headerHasVariable || indices.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AppCard(
                    margin: EdgeInsets.zero,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Personalize Variables',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: primaryText,
                          ),
                        ),
                      const SizedBox(height: AppSpacing.sm),
                      if (tpl.headerHasVariable) ...[
                        TextField(
                          controller: _headerSampleController,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Header {{1}}',
                            hintText: 'Enter header variable text',
                          ),
                        ),
                        if (indices.isNotEmpty)
                          const SizedBox(height: AppSpacing.md),
                      ],
                      for (var i = 0; i < indices.length; i++) ...[
                        TextField(
                          controller: _varControllers[indices[i]],
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(
                                left: 10,
                                right: 6,
                              ),
                              child: Chip(
                                visualDensity: VisualDensity.compact,
                                label: Text(
                                  '{{${indices[i]}}}',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: accent,
                                  ),
                                ),
                                backgroundColor: accent.withValues(alpha: 0.12),
                                side: BorderSide.none,
                              ),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 0,
                              minHeight: 0,
                            ),
                            labelText:
                                i < tpl.variables.length &&
                                    tpl.variables[i].name.isNotEmpty
                                ? tpl.variables[i].name
                                : 'Variable ${indices[i]}',
                            hintText:
                                i < tpl.variables.length &&
                                    (tpl.variables[i].sample ?? '').isNotEmpty
                                ? 'Sample: ${tpl.variables[i].sample}'
                                : 'Enter value',
                          ),
                        ),
                        if (i < indices.length - 1)
                          const SizedBox(height: AppSpacing.md),
                      ],
                    ],
                  ),
                ),
              ],

              if (isMediaHeader) ...[
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  margin: EdgeInsets.zero,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${headerType!} Media Attachment',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: primaryText,
                        ),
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
                                : () => _uploadHeaderMedia(headerType),
                            icon: _uploadingMedia
                                ? const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(
                                    Icons.upload_file_rounded,
                                    size: 18,
                                  ),
                            label: const Text('Upload'),
                          ),
                        ],
                      ),
                      if (headerType == 'DOCUMENT') ...[
                        const SizedBox(height: AppSpacing.md),
                        TextField(
                          controller: _headerFilenameController,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Document Filename (optional)',
                            hintText: 'e.g. brochure.pdf',
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
            ),
          ),
        ),

        // Full-width Pinned Bottom Send Action Bar
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.md + MediaQuery.paddingOf(context).bottom,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface(context),
            border: Border(top: BorderSide(color: AppColors.border(context))),
          ),
          child: AppButton(
            label: 'Send Template Message',
            icon: Icons.send_rounded,
            fullWidth: true,
            size: AppButtonSize.lg,
            onPressed: () {
              final values = indices
                  .map((idx) => _varControllers[idx]?.text.trim() ?? '')
                  .toList();
              final customUrl = _headerMediaUrlController.text.trim();
              final customFile = _headerFilenameController.text.trim();
              final customHeaderText = _headerSampleController.text.trim();

              final templateParams = <String, dynamic>{
                if (customHeaderText.isNotEmpty)
                  'header_text': customHeaderText,
                if (customUrl.isNotEmpty) 'header_media_url': customUrl,
                if (customFile.isNotEmpty) 'header_filename': customFile,
              };

              Navigator.of(context).pop(
                SelectedTemplateSendPayload(
                  templateId: tpl.id.toString(),
                  templateName: tpl.name,
                  previewBody: _renderPreviewText(tpl),
                  headerType: headerType,
                  headerText: tpl.headerText,
                  headerMediaUrl: customUrl.isNotEmpty
                      ? customUrl
                      : sampleHeaderUrl,
                  bodyValues: values,
                  templateParams: templateParams.isNotEmpty
                      ? templateParams
                      : null,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  IconData _btnIcon(String upperType) {
    switch (upperType) {
      case 'URL':
        return Icons.open_in_new_rounded;
      case 'PHONE_NUMBER':
        return Icons.call_rounded;
      case 'COPY_CODE':
        return Icons.copy_rounded;
      case 'FLOW':
        return Icons.dynamic_form_outlined;
      default:
        return Icons.reply_rounded;
    }
  }
}

class _ModernTemplateCard extends StatelessWidget {
  final MessageTemplate template;
  final VoidCallback onTap;

  const _ModernTemplateCard({required this.template, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);
    final primaryText = isDark ? Colors.white : AppColors.slate900;
    final snippetBg = isDark
        ? AppColors.gray800.withValues(alpha: 0.72)
        : AppColors.slate50;
    final headerType = template.effectiveHeaderType;
    final paramCount = template.parameterCount;
    final btnCount = template.effectiveButtons.length;

    return AppCard(
      onTap: onTap,
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(_headerIcon(headerType), size: 18, color: accent),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      template.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                        height: 1.25,
                        color: primaryText,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      [
                        template.language.toUpperCase(),
                        ?headerType,
                        if (paramCount > 0)
                          '$paramCount var${paramCount == 1 ? '' : 's'}',
                        if (btnCount > 0)
                          '$btnCount btn${btnCount == 1 ? '' : 's'}',
                      ].join(' • '),
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  ],
                ),
              ),
              if (template.category.isNotEmpty) ...[
                const SizedBox(width: AppSpacing.sm),
                _CategoryChip(category: template.category),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: snippetBg,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(
                  color: AppColors.border(context),
                ),
              ),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(width: 3.5, color: accent),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.sm,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (template.headerText.isNotEmpty) ...[
                              Text(
                                template.headerText,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: primaryText,
                                ),
                              ),
                              const SizedBox(height: 3),
                            ],
                            _HighlightedTemplateText(
                              rawBody: template.bodyText.isNotEmpty
                                  ? template.bodyText
                                  : '(Empty template body)',
                              values: {
                                for (var i = 0;
                                    i < template.variables.length;
                                    i++)
                                  i + 1: template.variables[i].sample ?? '',
                              },
                              textColor: primaryText.withValues(alpha: 0.9),
                              accent: accent,
                              maxLines: 3,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Preview & Send',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: accent,
                ),
              ),
              const SizedBox(width: 3),
              Icon(Icons.arrow_forward_rounded, size: 15, color: accent),
            ],
          ),
        ],
      ),
    );
  }

  IconData _headerIcon(String? headerType) {
    switch (headerType) {
      case 'IMAGE':
        return Icons.image_outlined;
      case 'VIDEO':
        return Icons.videocam_outlined;
      case 'DOCUMENT':
        return Icons.description_outlined;
      default:
        return Icons.bookmark_added_outlined;
    }
  }
}

class _CategoryChip extends StatelessWidget {
  final String category;

  const _CategoryChip({required this.category});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final upper = category.toUpperCase();
    final color = switch (upper) {
      'MARKETING' => isDark
          ? const Color(0xFFA78BFA)
          : const Color(0xFF7C3AED),
      'UTILITY' => AppColors.info,
      'AUTHENTICATION' => AppColors.warning,
      _ => AppColors.neutral,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.20 : 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        upper,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }
}

class _HighlightedTemplateText extends StatelessWidget {
  final String rawBody;
  final Map<int, String> values;
  final Color textColor;
  final Color accent;
  final int? maxLines;

  const _HighlightedTemplateText({
    required this.rawBody,
    required this.values,
    required this.textColor,
    required this.accent,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    final spans = <InlineSpan>[];
    final regex = RegExp(r'\{\{(\d+)\}\}');
    var lastEnd = 0;

    for (final match in regex.allMatches(rawBody)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(text: rawBody.substring(lastEnd, match.start)));
      }
      final idx = int.tryParse(match.group(1) ?? '');
      final entered = idx != null ? (values[idx]?.trim() ?? '') : '';
      final display = entered.isNotEmpty ? entered : match.group(0)!;
      spans.add(
        TextSpan(
          text: display,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: accent,
            backgroundColor: accent.withValues(alpha: 0.14),
          ),
        ),
      );
      lastEnd = match.end;
    }

    if (lastEnd < rawBody.length) {
      spans.add(TextSpan(text: rawBody.substring(lastEnd)));
    }

    return Text.rich(
      TextSpan(
        style: TextStyle(fontSize: 13.5, height: 1.38, color: textColor),
        children: spans,
      ),
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : TextOverflow.visible,
    );
  }
}

class _PreviewImageBanner extends StatelessWidget {
  final String url;
  final bool isDark;

  const _PreviewImageBanner({required this.url, required this.isDark});

  @override
  Widget build(BuildContext context) {
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              url,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _fallback(context),
            ),
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: _fallback(context),
    );
  }

  Widget _fallback(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.black.withValues(alpha: 0.24)
            : Colors.black.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.image_outlined,
            size: 22,
            color: AppColors.accent(context),
          ),
          const SizedBox(width: 8),
          const Text(
            'Image Header',
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _PreviewFileBanner extends StatelessWidget {
  final String type;
  final String filename;
  final bool isDark;

  const _PreviewFileBanner({
    required this.type,
    required this.filename,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final isVideo = type == 'VIDEO';
    final color = isVideo ? AppColors.info : AppColors.danger;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.black.withValues(alpha: 0.24)
            : Colors.black.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isVideo ? Icons.play_arrow_rounded : Icons.description_rounded,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              isVideo
                  ? 'Video Header'
                  : (filename.isEmpty ? 'Document Header' : filename),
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
    );
  }
}
