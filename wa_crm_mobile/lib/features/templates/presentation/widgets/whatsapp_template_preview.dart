import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class WhatsAppTemplatePreview extends StatefulWidget {
  final MessageTemplate template;
  final bool showMetaHeader;
  final bool initiallyExpandedParams;

  const WhatsAppTemplatePreview({
    super.key,
    required this.template,
    this.showMetaHeader = true,
    this.initiallyExpandedParams = false,
  });

  @override
  State<WhatsAppTemplatePreview> createState() =>
      _WhatsAppTemplatePreviewState();
}

class _WhatsAppTemplatePreviewState extends State<WhatsAppTemplatePreview> {
  late bool _showParams;

  @override
  void initState() {
    super.initState();
    _showParams = widget.initiallyExpandedParams;
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.template;
    final params = t.parameterEntries;
    final buttons = t.effectiveButtons;
    final headerType = t.effectiveHeaderType;
    final headerText = t.headerText;
    final footerText = t.footerText;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.chatBackground(context),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border(context)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.showMetaHeader)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 6,
              ),
              color: const Color(0xFF075E54),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 11,
                    backgroundColor: Colors.white24,
                    child: Text(
                      'B',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  const Expanded(
                    child: Text(
                      'Business',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (t.category.isNotEmpty) _CategoryPill(category: t.category),
                  if (params.isNotEmpty) ...[
                    const SizedBox(width: 6),
                    InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      onTap: () => setState(() => _showParams = !_showParams),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _showParams
                              ? AppColors.warning
                              : Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Text(
                          'PARAMS ${params.length}',
                          style: TextStyle(
                            color: _showParams ? Colors.black87 : Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppBubble(
                  outbound: false,
                  shadow: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (headerType != null) ...[
                        _buildHeader(context, headerType, headerText, t),
                        const SizedBox(height: 6),
                      ],
                      if (t.isEmail && (t.subject ?? '').isNotEmpty) ...[
                        Text(
                          'Subject: ${t.subject}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                      Text(
                        t.bodyText.isNotEmpty
                            ? (_showParams ? t.bodyText : t.renderedBodyPreview)
                            : '(No body content)',
                        style: const TextStyle(fontSize: 13.5, height: 1.35),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (footerText.isNotEmpty)
                            Expanded(
                              child: Text(
                                footerText,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.subtitle(context),
                                ),
                              ),
                            )
                          else
                            const Spacer(),
                          Text(
                            '10:30',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.subtitle(context),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                if (buttons.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  ...buttons.map(
                    (b) => Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface(context),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(color: AppColors.border(context)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _buttonIcon(b.upperType),
                            size: 14,
                            color: AppColors.info,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              b.text.isNotEmpty ? b.text : b.upperType,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.info,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                if (_showParams && params.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.surface(context),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.warning200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Parameters (${params.length})',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: AppColors.warning700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ...params.map(
                          (p) => Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: Row(
                              children: [
                                Text(
                                  '${p.slot}: ',
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    '${p.name} • ${(p.sample ?? '').isNotEmpty ? '"${p.sample}"' : 'no sample'}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: AppColors.subtitle(context),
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
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    String headerType,
    String headerText,
    MessageTemplate t,
  ) {
    final url = t.headerMediaUrl ?? '';
    switch (headerType) {
      case 'TEXT':
        if (headerText.isEmpty) return const SizedBox.shrink();
        final display = (!_showParams &&
                t.headerHasVariable &&
                (t.headerSample ?? '').trim().isNotEmpty)
            ? headerText.replaceAll('{{1}}', t.headerSample!.trim())
            : headerText;
        return Text(
          display,
          style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800),
        );
      case 'IMAGE':
        if (url.isNotEmpty &&
            (url.startsWith('http://') || url.startsWith('https://'))) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: Image.network(
              url,
              height: 110,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _mediaPlaceholder(
                context,
                Icons.image_outlined,
                'Image Header',
              ),
            ),
          );
        }
        return _mediaPlaceholder(context, Icons.image_outlined, 'Image Header');
      case 'VIDEO':
        return _mediaPlaceholder(
          context,
          Icons.play_circle_outline_rounded,
          'Video Header',
        );
      case 'DOCUMENT':
        return _mediaPlaceholder(
          context,
          Icons.description_outlined,
          t.headerMediaFilename,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _mediaPlaceholder(BuildContext context, IconData icon, String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.slate100,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.subtitle(context)),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppColors.slate700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _buttonIcon(String upperType) {
    switch (upperType) {
      case 'URL':
        return Icons.open_in_new_rounded;
      case 'PHONE_NUMBER':
        return Icons.call_outlined;
      case 'COPY_CODE':
        return Icons.copy_rounded;
      case 'FLOW':
        return Icons.dynamic_form_outlined;
      default:
        return Icons.reply_rounded;
    }
  }
}

class _CategoryPill extends StatelessWidget {
  final String category;

  const _CategoryPill({required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        category.toUpperCase(),
        style: const TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}
