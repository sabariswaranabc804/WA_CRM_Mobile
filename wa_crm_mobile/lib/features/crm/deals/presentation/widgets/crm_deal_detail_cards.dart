import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

String _formatTs(String? raw) {
  if (raw == null || raw.isEmpty) return '';
  final dt = DateTime.tryParse(raw)?.toLocal();
  return dt == null ? raw : fullDateTime(dt);
}

/// Structured `FINANCE & INSURANCE DETAILS` card matching `/crm/deals/2`.
class CrmDealFinanceCard extends StatelessWidget {
  final Map<String, dynamic> attributes;

  const CrmDealFinanceCard({super.key, required this.attributes});

  static const _keys = <(String, String)>[
    ('product', 'Product'),
    ('amount', 'Amount'),
    ('tenure', 'Tenure'),
    ('employment_type', 'Employment type'),
  ];

  String _valueFor(String key) {
    final v = attributes[key];
    if (v == null || v.toString().trim().isEmpty) return '—';
    return v.toString().trim();
  }

  @override
  Widget build(BuildContext context) {
    final knownKeys = _keys.map((e) => e.$1).toSet();
    final extraEntries = attributes.entries
        .where(
          (e) =>
              !knownKeys.contains(e.key) &&
              e.key != 'crm_lead_id' &&
              e.key != 'lead_source' &&
              e.value != null &&
              e.value.toString().trim().isNotEmpty,
        )
        .toList();

    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (key, label) in _keys) AppInfoRow(label, _valueFor(key)),
          for (final entry in extraEntries)
            AppInfoRow(
              entry.key.replaceAll('_', ' '),
              entry.value.toString().trim(),
            ),
        ],
      ),
    );
  }
}

/// Meetings card for Deal Detail with live appointments & Book button.
class CrmDealMeetingsCard extends StatelessWidget {
  final List<CrmMeetingItem> meetings;
  final bool canBook;
  final VoidCallback onBook;

  const CrmDealMeetingsCard({
    super.key,
    required this.meetings,
    required this.canBook,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'MEETINGS (${meetings.length})',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                  color: AppColors.subtitle(context),
                ),
              ),
            ),
            if (canBook)
              TextButton.icon(
                icon: const Icon(Icons.event_available_outlined, size: 16),
                label: const Text('Book'),
                onPressed: onBook,
              ),
          ],
        ),
        AppCard(
          margin: EdgeInsets.zero,
          child: meetings.isEmpty
              ? Text(
                  'No meetings booked yet.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.subtitle(context),
                  ),
                )
              : Column(
                  children: meetings
                      .map(
                        (m) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                          child: Row(
                            children: [
                              Icon(
                                Icons.event_outlined,
                                size: 18,
                                color: AppColors.accent(context),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      m.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      [
                                        if (m.startsAt != null)
                                          _formatTs(m.startsAt),
                                        '${m.durationMinutes} min',
                                      ].join(' • '),
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: AppColors.subtitle(context),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              AppBadge.status(m.status),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
        ),
      ],
    );
  }
}

/// Structured Deal Timeline card matching `/crm/deals/2` event history.
class CrmDealTimelineCard extends StatelessWidget {
  final List<CrmDealActivity> activities;

  const CrmDealTimelineCard({super.key, required this.activities});

  IconData _iconFor(String type) {
    final t = type.toLowerCase();
    if (t.contains('stage')) return Icons.swap_horiz_rounded;
    if (t.contains('assign')) return Icons.person_outline_rounded;
    if (t.contains('call')) return Icons.phone_outlined;
    if (t.contains('meeting') || t.contains('appointment')) {
      return Icons.event_outlined;
    }
    if (t.contains('note')) return Icons.sticky_note_2_outlined;
    if (t.contains('system')) return Icons.settings_outlined;
    return Icons.timeline_rounded;
  }

  String _titleFor(String type) {
    final cleaned = type.replaceAll('_', ' ').trim();
    if (cleaned.isEmpty) return 'Event';
    return cleaned
        .split(' ')
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent(context);
    final subtitle = AppColors.subtitle(context);
    return AppCard(
      margin: EdgeInsets.zero,
      child: activities.isEmpty
          ? Text(
              'No activity yet.',
              style: TextStyle(fontSize: 13, color: subtitle),
            )
          : Column(
              children: List.generate(activities.length, (i) {
                final a = activities[i];
                final isLast = i == activities.length - 1;
                final ts = _formatTs(a.createdAt);
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        width: 28,
                        child: Column(
                          children: [
                            Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.12),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _iconFor(a.type),
                                size: 14,
                                color: accent,
                              ),
                            ),
                            if (!isLast)
                              Expanded(
                                child: Container(
                                  width: 1.5,
                                  color: AppColors.border(context),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            bottom: isLast ? 0 : AppSpacing.md,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      _titleFor(a.type),
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  if (ts.isNotEmpty)
                                    Text(
                                      ts,
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        color: subtitle,
                                      ),
                                    ),
                                ],
                              ),
                              if (a.body != null && a.body!.trim().isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  a.body!.trim(),
                                  style: const TextStyle(
                                    fontSize: 13,
                                    height: 1.35,
                                  ),
                                ),
                              ],
                              if (a.userName != null &&
                                  a.userName!.trim().isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  'By ${a.userName!.trim()}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: subtitle,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
    );
  }
}
