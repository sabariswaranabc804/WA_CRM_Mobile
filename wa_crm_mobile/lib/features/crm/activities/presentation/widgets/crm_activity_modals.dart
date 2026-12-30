import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_params.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Schedule / Edit Task modal matching `ACTIVITIES_MODULE_REPORT.md`.
class ScheduleTaskSheet extends StatefulWidget {
  final CrmTaskItem? task;
  final List<CrmDeal> deals;
  final List<CrmLeadOwnerOption> owners;
  final Future<void> Function(SaveCrmTaskParams params) onSubmit;

  const ScheduleTaskSheet({
    super.key,
    this.task,
    required this.deals,
    required this.owners,
    required this.onSubmit,
  });

  @override
  State<ScheduleTaskSheet> createState() => _ScheduleTaskSheetState();
}

class _ScheduleTaskSheetState extends State<ScheduleTaskSheet> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late String _type;
  late String _priority;
  String? _dealId;
  String? _ownerId;
  DateTime? _dueAt;
  bool _saving = false;

  bool get isEditing => widget.task != null;

  static const _types = <(String, String)>[
    ('follow_up', 'Follow-up'),
    ('call', 'Call'),
    ('meeting', 'Meeting'),
    ('demo', 'Demo'),
    ('site_visit', 'Site visit'),
    ('document', 'Document'),
    ('other', 'Other'),
  ];

  @override
  void initState() {
    super.initState();
    final t = widget.task;
    _titleCtrl = TextEditingController(text: t?.title ?? '');
    _descCtrl = TextEditingController(text: t?.description ?? '');
    _type = t?.taskType ?? 'follow_up';
    _priority = t?.priority ?? 'medium';
    _dealId = t?.leadId;
    _ownerId = t?.ownerId;
    _dueAt = t?.dueAt != null ? DateTime.tryParse(t!.dueAt!)?.toLocal() : null;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDue() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _dueAt ?? now.add(const Duration(days: 1)),
      firstDate: now.subtract(const Duration(days: 1)),
      lastDate: DateTime(now.year + 3),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dueAt ?? now),
    );
    if (!mounted) return;
    setState(() {
      _dueAt = DateTime(
        date.year,
        date.month,
        date.day,
        time?.hour ?? 10,
        time?.minute ?? 0,
      );
    });
  }

  Future<void> _submit() async {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) {
      showAppSnack(context, 'Title is required', isError: true);
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSubmit(
        SaveCrmTaskParams(
          title: title,
          description: _descCtrl.text,
          type: _type,
          priority: _priority,
          dueAt: _dueAt?.toUtc().toIso8601String(),
          assignedTo: _ownerId,
          leadId: _dealId,
        ),
      );
      if (!mounted) return;
      showAppSnack(context, isEditing ? 'Task updated' : 'Task created');
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppSheetGrabber(),
            const SizedBox(height: AppSpacing.md),
            Text(
              isEditing ? 'Edit task' : 'Schedule a task',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            AppInput(controller: _titleCtrl, label: 'Title *'),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _types.any((e) => e.$1 == _type)
                        ? _type
                        : 'follow_up',
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Type',
                      border: OutlineInputBorder(),
                    ),
                    items: _types
                        .map((e) =>
                            DropdownMenuItem(value: e.$1, child: Text(e.$2)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _type = v);
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: const ['low', 'medium', 'high'].contains(_priority)
                        ? _priority
                        : 'medium',
                    decoration: const InputDecoration(
                      labelText: 'Priority',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'low', child: Text('Low')),
                      DropdownMenuItem(value: 'medium', child: Text('Medium')),
                      DropdownMenuItem(value: 'high', child: Text('High')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _priority = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              icon: const Icon(Icons.schedule_rounded, size: 18),
              label: Text(
                _dueAt == null ? 'Due date (optional)' : fullDateTime(_dueAt),
              ),
              onPressed: _pickDue,
            ),
            if (!isEditing && widget.deals.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              DropdownButtonFormField<String>(
                initialValue:
                    widget.deals.any((d) => d.id == _dealId) ? _dealId : null,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Deal (optional)',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem(value: null, child: Text('No deal')),
                  ...widget.deals.map(
                    (d) => DropdownMenuItem(
                      value: d.id,
                      child: Text(
                        d.displayTitle,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
                onChanged: (v) => setState(() => _dealId = v),
              ),
            ],
            if (widget.owners.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              DropdownButtonFormField<String>(
                initialValue:
                    widget.owners.any((o) => o.id == _ownerId) ? _ownerId : null,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Assigned to',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem(
                    value: null,
                    child: Text('Unassigned'),
                  ),
                  ...widget.owners.map(
                    (o) => DropdownMenuItem(value: o.id, child: Text(o.name)),
                  ),
                ],
                onChanged: (v) => setState(() => _ownerId = v),
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
            AppInput(
              controller: _descCtrl,
              label: 'Description',
              maxLines: 3,
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: isEditing ? 'Save' : 'Create task',
              isLoading: _saving,
              onPressed: _submit,
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.subtitle(context)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Book a Meeting modal matching `ACTIVITIES_MODULE_REPORT.md`.
class BookMeetingSheet extends StatefulWidget {
  final String? leadId;
  final Future<void> Function(BookMeetingParams params) onSubmit;

  const BookMeetingSheet({
    super.key,
    this.leadId,
    required this.onSubmit,
  });

  @override
  State<BookMeetingSheet> createState() => _BookMeetingSheetState();
}

class _BookMeetingSheetState extends State<BookMeetingSheet> {
  final _titleCtrl = TextEditingController(text: 'Meeting');
  final _tzCtrl = TextEditingController(text: 'Asia/Kolkata');
  final _notesCtrl = TextEditingController();
  late DateTime _startsAt;
  int _duration = 30;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _startsAt = DateTime(now.year, now.month, now.day, now.hour + 1);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _tzCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickStart() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startsAt,
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 2),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_startsAt),
    );
    if (!mounted) return;
    setState(() {
      _startsAt = DateTime(
        date.year,
        date.month,
        date.day,
        time?.hour ?? 10,
        time?.minute ?? 0,
      );
    });
  }

  Future<void> _submit() async {
    if (_titleCtrl.text.trim().isEmpty) {
      showAppSnack(context, 'Title is required', isError: true);
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSubmit(
        BookMeetingParams(
          title: _titleCtrl.text,
          description: _notesCtrl.text,
          startsAt: _startsAt.toUtc().toIso8601String(),
          durationMinutes: _duration,
          inviteeTimezone: _tzCtrl.text.trim().isEmpty
              ? 'Asia/Kolkata'
              : _tzCtrl.text.trim(),
          leadId: widget.leadId,
        ),
      );
      if (!mounted) return;
      showAppSnack(context, 'Meeting booked');
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppSheetGrabber(),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Book a meeting',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            AppInput(controller: _titleCtrl, label: 'Title *'),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              icon: const Icon(Icons.event_outlined, size: 18),
              label: Text('Starts: ${fullDateTime(_startsAt)}'),
              onPressed: _pickStart,
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<int>(
              initialValue: _duration,
              decoration: const InputDecoration(
                labelText: 'Duration',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 15, child: Text('15 minutes')),
                DropdownMenuItem(value: 30, child: Text('30 minutes')),
                DropdownMenuItem(value: 45, child: Text('45 minutes')),
                DropdownMenuItem(value: 60, child: Text('1 hour')),
                DropdownMenuItem(value: 90, child: Text('1.5 hours')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _duration = v);
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            AppInput(
              controller: _tzCtrl,
              label: "Customer's timezone",
            ),
            const SizedBox(height: AppSpacing.sm),
            AppInput(
              controller: _notesCtrl,
              label: 'Notes (optional)',
              maxLines: 2,
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: 'Book meeting',
              isLoading: _saving,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

/// Log a Call modal matching `ACTIVITIES_MODULE_REPORT.md`.
class LogCallSheet extends StatefulWidget {
  final List<CrmDeal> deals;
  final Future<void> Function(LogCallParams params) onSubmit;

  const LogCallSheet({super.key, required this.deals, required this.onSubmit});

  @override
  State<LogCallSheet> createState() => _LogCallSheetState();
}

class _LogCallSheetState extends State<LogCallSheet> {
  final _durCtrl = TextEditingController(text: '1');
  final _notesCtrl = TextEditingController();
  String? _dealId;
  String _direction = 'outbound';
  String _outcome = 'connected';
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _dealId = widget.deals.isNotEmpty ? widget.deals.first.id : null;
  }

  @override
  void dispose() {
    _durCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_dealId == null || _dealId!.isEmpty) {
      showAppSnack(context, 'Select a deal first', isError: true);
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSubmit(
        LogCallParams(
          leadId: _dealId!,
          direction: _direction,
          outcome: _outcome,
          durationMinutes: double.tryParse(_durCtrl.text.trim()) ?? 0,
          notes: _notesCtrl.text,
        ),
      );
      if (!mounted) return;
      showAppSnack(context, 'Call logged');
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppSheetGrabber(),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Log a call',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            DropdownButtonFormField<String>(
              initialValue: _dealId,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Deal *',
                border: OutlineInputBorder(),
              ),
              items: widget.deals
                  .map(
                    (d) => DropdownMenuItem(
                      value: d.id,
                      child: Text(d.displayTitle, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _dealId = v),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _direction,
                    decoration: const InputDecoration(
                      labelText: 'Direction',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'outbound',
                        child: Text('Outbound'),
                      ),
                      DropdownMenuItem(
                        value: 'inbound',
                        child: Text('Inbound'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _direction = v);
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _outcome,
                    decoration: const InputDecoration(
                      labelText: 'Outcome',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'connected',
                        child: Text('Connected'),
                      ),
                      DropdownMenuItem(
                        value: 'no_answer',
                        child: Text('No answer'),
                      ),
                      DropdownMenuItem(value: 'busy', child: Text('Busy')),
                      DropdownMenuItem(
                        value: 'voicemail',
                        child: Text('Voicemail'),
                      ),
                      DropdownMenuItem(
                        value: 'wrong_number',
                        child: Text('Wrong number'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _outcome = v);
                    },
                  ),
                ),
              ],
            ),
            if (_outcome == 'connected') ...[
              const SizedBox(height: AppSpacing.sm),
              AppInput(
                controller: _durCtrl,
                label: 'Duration (minutes)',
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
            AppInput(
              controller: _notesCtrl,
              label: 'Notes',
              maxLines: 3,
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: 'Log call',
              isLoading: _saving,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
