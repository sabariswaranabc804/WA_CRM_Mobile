import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/phone_parser.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_params.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_template.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/create_campaign_controller.dart';
import 'package:wa_crm_mobile/features/segments/domain/models/contact_list.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/segments_controller.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/channel_account.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CreateCampaignWizard extends ConsumerStatefulWidget {
  const CreateCampaignWizard({super.key});

  @override
  ConsumerState<CreateCampaignWizard> createState() =>
      _CreateCampaignWizardState();
}

class _CreateCampaignWizardState extends ConsumerState<CreateCampaignWizard> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _templateSearchController =
      TextEditingController();
  final TextEditingController _headerTextController = TextEditingController();
  final TextEditingController _headerMediaController = TextEditingController();
  final TextEditingController _headerFilenameController =
      TextEditingController();
  final PhoneController _chipPhoneController = PhoneController(
    initialValue: const PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  final TextEditingController _bulkPasteController = TextEditingController();

  int _step = 0;

  // Step 2: Approved templates
  CampaignTemplateOption? _selectedTemplate;

  // Step 3: Contact Segments
  ContactList? _selectedSegment;

  // Step 4: Variables, button params, schedule
  final Map<int, TextEditingController> _varControllers = {};
  final Map<int, TextEditingController> _buttonControllers = {};
  bool _scheduleEnabled = false;
  DateTime? _scheduledDateTime;

  CreateCampaignState get _wizardState =>
      ref.read(createCampaignControllerProvider);
  CreateCampaignController get _controller =>
      ref.read(createCampaignControllerProvider.notifier);

  String get _channel => _wizardState.channel;
  List<CampaignTemplateOption> get _templates => _wizardState.templates;
  bool get _loadingTemplates => _wizardState.loadingTemplates;
  String? get _templatesError => _wizardState.templatesError;
  List<ChannelAccount> get _accounts => _wizardState.accounts;
  bool get _loadingAccounts => _wizardState.loadingAccounts;
  String? get _accountsError => _wizardState.accountsError;
  ChannelAccount? get _selectedAccount => _wizardState.selectedAccount;
  bool get _isSubmitting => _wizardState.isSubmitting;

  final List<String> _rawNumbers = [];
  bool _isBulkPasteMode = true;

  BulkPhoneParseResult get _bulkResult =>
      PhoneParser.parseBulk(_bulkPasteController.text);

  List<String> get _parsedRawNumbers =>
      _isBulkPasteMode ? _bulkResult.validNumbers : _rawNumbers;

  void _addRawNumbersFromInput() {
    final value = _chipPhoneController.value;
    if (value.nsn.trim().isEmpty) return;
    final normalized = PhoneParser.normalizePhone(
      value.international,
      defaultCountryCode: '+${value.countryCode}',
    );
    if (normalized == null) {
      showAppSnack(
        context,
        'Enter a valid phone number with country code',
        isError: true,
      );
      return;
    }
    setState(() {
      if (!_rawNumbers.contains(normalized)) {
        _rawNumbers.add(normalized);
      }
      _chipPhoneController.value = PhoneNumber(
        isoCode: value.isoCode,
        nsn: '',
      );
    });
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final segState = ref.read(segmentsControllerProvider);
      if (segState.segments.isEmpty && !segState.isLoading) {
        ref.read(segmentsControllerProvider.notifier).loadSegments();
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _templateSearchController.dispose();
    _headerTextController.dispose();
    _headerMediaController.dispose();
    _headerFilenameController.dispose();
    _chipPhoneController.dispose();
    _bulkPasteController.dispose();
    for (final c in _varControllers.values) {
      c.dispose();
    }
    for (final c in _buttonControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _loadTemplates() => _controller.loadTemplates();

  Future<void> _loadAccounts() => _controller.loadAccounts();

  void _selectTemplate(CampaignTemplateOption template) {
    for (final c in _varControllers.values) {
      c.dispose();
    }
    _varControllers.clear();

    for (final c in _buttonControllers.values) {
      c.dispose();
    }
    _buttonControllers.clear();

    final indices = template.bodyVariableIndices;
    for (var i = 0; i < indices.length; i++) {
      final varIndex = indices[i];
      final sample =
          i < template.variables.length ? (template.variables[i].sample ?? '') : '';
      _varControllers[varIndex] = TextEditingController(text: sample);
    }

    for (final btn in template.parameterizedButtons) {
      _buttonControllers[btn.index] = TextEditingController();
    }

    _headerTextController.clear();
    _headerMediaController.text = template.headerMediaUrl ?? '';
    _headerFilenameController.clear();

    setState(() => _selectedTemplate = template);
  }

  bool _canProceedFromStep(int step) {
    switch (step) {
      case 0:
        if (_nameController.text.trim().isEmpty) {
          showAppSnack(context, 'Enter a campaign name', isError: true);
          return false;
        }
        return true;
      case 1:
        if (_selectedTemplate == null) {
          showAppSnack(context, 'Select an approved template', isError: true);
          return false;
        }
        return true;
      case 2:
        if (_selectedAccount == null) {
          showAppSnack(context, 'Select a WhatsApp sender account', isError: true);
          return false;
        }
        if (_isBulkPasteMode && _bulkResult.hasErrors) {
          showAppSnack(
            context,
            'Fix invalid or duplicate phone numbers before continuing',
            isError: true,
          );
          return false;
        }
        if (_selectedSegment == null && _parsedRawNumbers.isEmpty) {
          showAppSnack(
            context,
            'Select a target segment or enter raw phone numbers',
            isError: true,
          );
          return false;
        }
        return true;
      default:
        return true;
    }
  }

  void _nextStep() {
    if (!_canProceedFromStep(_step)) return;
    if (_step < 3) {
      setState(() => _step += 1);
    }
  }

  Future<void> _pickScheduleDateTime() async {
    final now = DateTime.now();
    final initial = _scheduledDateTime ?? now.add(const Duration(hours: 1));
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (pickedTime == null || !mounted) return;

    final combined = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    if (combined.isBefore(DateTime.now())) {
      showAppSnack(context, 'Pick a future date and time', isError: true);
      return;
    }

    setState(() => _scheduledDateTime = combined);
  }

  Map<String, dynamic> _buildTemplateParams(CampaignTemplateOption template) {
    final params = <String, dynamic>{};

    if (template.hasTextHeaderVariable &&
        _headerTextController.text.trim().isNotEmpty) {
      params['header_text'] = _headerTextController.text.trim();
    }

    if (template.hasMediaHeader &&
        _headerMediaController.text.trim().isNotEmpty) {
      params['header_media'] = _headerMediaController.text.trim();
      if (template.isDocumentHeader &&
          _headerFilenameController.text.trim().isNotEmpty) {
        params['header_filename'] = _headerFilenameController.text.trim();
      }
    }

    final pButtons = template.parameterizedButtons;
    if (pButtons.isNotEmpty) {
      final buttonEntries = <Map<String, dynamic>>[];
      for (final btn in pButtons) {
        final val = _buttonControllers[btn.index]?.text.trim() ?? '';
        if (btn.isCopyCode) {
          buttonEntries.add({'coupon_code': val});
        } else {
          buttonEntries.add({'url_suffix': val});
        }
      }
      if (buttonEntries.any((b) =>
          (b['url_suffix'] ?? b['coupon_code'] ?? '').toString().isNotEmpty)) {
        params['buttons'] = buttonEntries;
      }
    }

    return params;
  }

  Future<void> _submit({required bool launchNow}) async {
    final template = _selectedTemplate;
    final account = _selectedAccount;
    final segment = _selectedSegment;
    if (_isBulkPasteMode && _bulkResult.hasErrors) {
      showAppSnack(
        context,
        'Fix invalid or duplicate phone numbers before submitting',
        isError: true,
      );
      return;
    }
    final rawNumbers = _parsedRawNumbers;
    if (template == null ||
        account == null ||
        (segment == null && rawNumbers.isEmpty)) {
      return;
    }

    if (template.hasMediaHeader &&
        _headerMediaController.text.trim().isEmpty) {
      showAppSnack(
        context,
        'Enter header media URL for this ${template.headerType} template',
        isError: true,
      );
      return;
    }

    if (_scheduleEnabled && !launchNow && _scheduledDateTime == null) {
      showAppSnack(context, 'Pick a schedule date and time', isError: true);
      return;
    }

    final orderedVars = template.bodyVariableIndices
        .map((idx) => _varControllers[idx]?.text.trim() ?? '')
        .toList();

    final templateParams = _buildTemplateParams(template);
    final scheduledIso = (_scheduleEnabled && !launchNow && _scheduledDateTime != null)
        ? _scheduledDateTime!.toUtc().toIso8601String()
        : null;

    try {
      await _controller.submitCampaign(
        CreateCampaignParams(
          name: _nameController.text.trim(),
          channel: _channel,
          channelAccountId: account.id,
          templateId: template.id,
          contactListId: segment?.id,
          recipientPhones: rawNumbers,
          templateVariables: orderedVars,
          templateParams: templateParams,
          scheduledAt: scheduledIso,
        ),
        launchNow: launchNow,
      );

      if (!mounted) return;
      showAppSnack(
        context,
        launchNow
            ? 'Campaign launched successfully'
            : (scheduledIso != null
                ? 'Campaign scheduled'
                : 'Campaign saved as draft'),
      );
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      showAppSnack(
        context,
        e is ApiException ? e.message : 'Failed to create campaign',
        isError: true,
      );
    }
  }

  String _renderPreviewBody(CampaignTemplateOption t) {
    var text = t.body;
    for (final idx in t.bodyVariableIndices) {
      final val = _varControllers[idx]?.text.trim() ?? '';
      text = text.replaceAll(
        '{{$idx}}',
        val.isNotEmpty ? val : '{{$idx}}',
      );
    }
    return text;
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(createCampaignControllerProvider);
    final accent = AppColors.accent(context);
    final stepTitles = const [
      'Campaign Name',
      'Approved Template',
      'Sender & Audience',
      'Variables & Launch',
    ];

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'New Campaign',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          // Step Progress Header
          Container(
            color: AppColors.surface(context),
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.lg,
              AppSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Step ${_step + 1} of 4 • ${stepTitles[_step]}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: accent,
                      ),
                    ),
                    Text(
                      '${((_step + 1) * 25)}%',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: (_step + 1) / 4,
                    minHeight: 5,
                    backgroundColor: AppColors.border(context),
                    valueColor: AlwaysStoppedAnimation<Color>(accent),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: IndexedStack(
              index: _step,
              children: [
                _buildStep1Name(),
                _buildStep2Template(),
                _buildStep3SenderAndSegment(),
                _buildStep4VariablesAndSchedule(),
              ],
            ),
          ),

          // Bottom Navigation Footer
          Container(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface(context),
              border: Border(top: BorderSide(color: AppColors.border(context))),
            ),
            child: _step < 3
                ? Row(
                    children: [
                      if (_step > 0) ...[
                        Expanded(
                          child: AppButton(
                            label: 'Back',
                            variant: AppButtonVariant.outline,
                            onPressed: () => setState(() => _step -= 1),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                      ],
                      Expanded(
                        flex: 2,
                        child: AppButton(
                          label: 'Continue',
                          icon: Icons.arrow_forward_rounded,
                          onPressed: _nextStep,
                        ),
                      ),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: AppButton(
                              label: 'Back',
                              variant: AppButtonVariant.outline,
                              onPressed: _isSubmitting
                                  ? null
                                  : () => setState(() => _step -= 1),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: AppButton(
                              label: _scheduleEnabled ? 'Schedule' : 'Save Draft',
                              variant: AppButtonVariant.outline,
                              onPressed: _isSubmitting
                                  ? null
                                  : () => _submit(launchNow: false),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: AppButton(
                              label: _isSubmitting ? 'Sending...' : 'Launch Now',
                              icon: Icons.rocket_launch_rounded,
                              onPressed: _isSubmitting
                                  ? null
                                  : () => _submit(launchNow: true),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1Name() {
    final accent = AppColors.accent(context);
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Campaign Basics',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                'Give your WhatsApp broadcast a clear internal name.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.subtitle(context),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              TextField(
                controller: _nameController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Campaign Name *',
                  hintText: 'e.g. Q2 Product Launch Promo',
                  prefixIcon: Icon(Icons.campaign_outlined),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: accent.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.chat_rounded, color: accent),
                    const SizedBox(width: AppSpacing.md),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Channel: WhatsApp Business',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            'Broadcast uses approved Meta WhatsApp templates.',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep2Template() {
    final query = _templateSearchController.text.trim().toLowerCase();
    final filtered = query.isEmpty
        ? _templates
        : _templates
            .where((t) =>
                t.name.toLowerCase().contains(query) ||
                t.body.toLowerCase().contains(query) ||
                t.category.toLowerCase().contains(query))
            .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.sm,
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _templateSearchController,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    hintText: 'Search approved WhatsApp templates...',
                    prefixIcon: Icon(Icons.search_rounded),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              IconButton(
                tooltip: 'Reload templates',
                onPressed: _loadTemplates,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
        ),
        Expanded(
          child: _loadingTemplates
              ? const AppLoader()
              : _templatesError != null
                  ? AppErrorState(
                      message: _templatesError!,
                      onRetry: _loadTemplates,
                    )
                  : filtered.isEmpty
                      ? const AppEmptyState(
                          icon: Icons.article_outlined,
                          title: 'No approved templates found',
                          message:
                              'Only approved WhatsApp templates can be launched in campaigns.',
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                            vertical: AppSpacing.xs,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final t = filtered[index];
                            final selected = _selectedTemplate?.id == t.id;
                            final accent = AppColors.accent(context);
                            return Container(
                              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                              decoration: BoxDecoration(
                                color: AppColors.surface(context),
                                borderRadius: BorderRadius.circular(AppRadius.lg),
                                border: Border.all(
                                  color: selected
                                      ? accent
                                      : AppColors.border(context),
                                  width: selected ? 1.8 : 1,
                                ),
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(AppRadius.lg),
                                onTap: () => _selectTemplate(t),
                                child: Padding(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              t.name,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 14.5,
                                              ),
                                            ),
                                          ),
                                          AppBadge.status(t.status),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${t.category} • ${t.language}${t.headerType != null ? ' • ${t.headerType} header' : ''}${t.variableCount > 0 ? ' • ${t.variableCount} vars' : ''}',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: AppColors.subtitle(context),
                                        ),
                                      ),
                                      if (t.body.isNotEmpty) ...[
                                        const SizedBox(height: AppSpacing.xs),
                                        Text(
                                          t.body,
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
        ),
      ],
    );
  }

  Widget _buildStep3SenderAndSegment() {
    final segmentsState = ref.watch(segmentsControllerProvider);
    final segments = segmentsState.segments;
    final accent = AppColors.accent(context);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        // Section A: WhatsApp Sender Account
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'WhatsApp Sender Account *',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
            IconButton(
              icon: const Icon(Icons.refresh_rounded, size: 20),
              onPressed: _loadAccounts,
            ),
          ],
        ),
        if (_loadingAccounts)
          const Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: AppLoader(),
          )
        else if (_accountsError != null)
          AppErrorState(message: _accountsError!, onRetry: _loadAccounts)
        else if (_accounts.isEmpty)
          AppCard(
            margin: EdgeInsets.zero,
            child: Text(
              'No connected WhatsApp sender accounts found.',
              style: TextStyle(color: AppColors.subtitle(context)),
            ),
          )
        else
          ..._accounts.map((acc) {
            final selected = _selectedAccount?.id == acc.id;
            return Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.surface(context),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(
                  color: selected ? accent : AppColors.border(context),
                  width: selected ? 1.8 : 1,
                ),
              ),
              child: Material(
                type: MaterialType.transparency,
                child: ListTile(
                  onTap: () => _controller.selectAccount(acc),
                  leading: CircleAvatar(
                    backgroundColor: accent.withValues(alpha: 0.12),
                    child: Icon(Icons.phone_android_rounded, color: accent),
                  ),
                  title: Text(
                    acc.displayLabel,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    acc.displayPhone.isNotEmpty
                        ? acc.displayPhone
                        : acc.channel.toUpperCase(),
                  ),
                  trailing: AppBadge.status(acc.status),
                ),
              ),
            );
          }),

        const SizedBox(height: AppSpacing.xl),

        // Section B: Target Segment
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Flexible(
              child: Text(
                'Raw Numbers (optional)',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: true, label: Text('Bulk Paste')),
                ButtonSegment(value: false, label: Text('Chips')),
              ],
              selected: {_isBulkPasteMode},
              onSelectionChanged: (s) =>
                  setState(() => _isBulkPasteMode = s.first),
              style: SegmentedButton.styleFrom(
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                selectedBackgroundColor: accent.withValues(alpha: 0.16),
                selectedForegroundColor: accent,
                side: BorderSide(color: AppColors.border(context)),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!_isBulkPasteMode) ...[
                Text(
                  'Select a country code and add numbers one by one, or switch to Bulk Paste.',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.subtitle(context),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: PhoneFormField(
                        controller: _chipPhoneController,
                        countrySelectorNavigator:
                            const CountrySelectorNavigator.modalBottomSheet(),
                        isCountrySelectionEnabled: true,
                        isCountryButtonPersistent: true,
                        countryButtonStyle: const CountryButtonStyle(
                          showFlag: true,
                          showDialCode: true,
                          showIsoCode: false,
                        ),
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _addRawNumbersFromInput(),
                        decoration: InputDecoration(
                          hintText: '9876543210',
                          isDense: true,
                          filled: true,
                          fillColor: AppColors.surface(context),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: AppColors.border(context)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    FilledButton.icon(
                      onPressed: _addRawNumbersFromInput,
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('Add'),
                      style: FilledButton.styleFrom(
                        backgroundColor: accent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                if (_rawNumbers.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: _rawNumbers
                        .map(
                          (numStr) => InputChip(
                            label: Text(
                              numStr,
                              style: const TextStyle(fontSize: 12),
                            ),
                            onDeleted: () =>
                                setState(() => _rawNumbers.remove(numStr)),
                          ),
                        )
                        .toList(),
                  ),
                ],
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${_rawNumbers.length} recipient${_rawNumbers.length == 1 ? '' : 's'}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: accent,
                  ),
                ),
              ] else ...[
                Text(
                  'Paste from Excel (newlines/tabs) or type comma-separated numbers with country code (e.g. +91..., +1..., +44..., or 10-digit local numbers).',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.subtitle(context),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                TextFormField(
                  controller: _bulkPasteController,
                  maxLines: 5,
                  keyboardType: TextInputType.multiline,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: '+917654354659, +14155552671\n+447911123456',
                    filled: true,
                    fillColor: AppColors.surface(context),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: AppColors.border(context)),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(
                        'Valid: ${_bulkResult.validNumbers.length}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (_bulkResult.invalidTokens.isNotEmpty)
                      Chip(
                        visualDensity: VisualDensity.compact,
                        backgroundColor:
                            AppColors.danger.withValues(alpha: 0.12),
                        label: Text(
                          'Invalid: ${_bulkResult.invalidTokens.length}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.danger,
                          ),
                        ),
                      ),
                    if (_bulkResult.duplicateNumbers.isNotEmpty)
                      Chip(
                        visualDensity: VisualDensity.compact,
                        backgroundColor:
                            AppColors.warning700.withValues(alpha: 0.12),
                        label: Text(
                          'Duplicates: ${_bulkResult.duplicateNumbers.length}',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.warning700,
                          ),
                        ),
                      ),
                  ],
                ),
                if (_bulkResult.invalidTokens.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Invalid: ${_bulkResult.invalidTokens.take(3).join(', ')}${_bulkResult.invalidTokens.length > 3 ? '...' : ''}',
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.danger,
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Target Contact Segment (optional)',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
            IconButton(
              icon: const Icon(Icons.refresh_rounded, size: 20),
              onPressed: () =>
                  ref.read(segmentsControllerProvider.notifier).loadSegments(),
            ),
          ],
        ),
        if (segmentsState.isLoading && segments.isEmpty)
          const Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: AppLoader(),
          )
        else if (segments.isEmpty)
          AppCard(
            margin: EdgeInsets.zero,
            child: Text(
              'No contact lists or segments available.',
              style: TextStyle(color: AppColors.subtitle(context)),
            ),
          )
        else
          ...segments.map((seg) {
            final selected = _selectedSegment?.id == seg.id;
            return Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.surface(context),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(
                  color: selected ? accent : AppColors.border(context),
                  width: selected ? 1.8 : 1,
                ),
              ),
              child: Material(
                type: MaterialType.transparency,
                child: ListTile(
                  onTap: () => setState(() => _selectedSegment = seg),
                  leading: CircleAvatar(
                    backgroundColor: accent.withValues(alpha: 0.12),
                    child: Icon(
                      seg.isDynamic
                          ? Icons.auto_awesome_rounded
                          : Icons.group_rounded,
                      color: accent,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    seg.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${seg.type.toUpperCase()} • ${seg.recipientCount} recipients',
                  ),
                  trailing: selected
                      ? Icon(Icons.check_circle_rounded, color: accent)
                      : null,
                ),
              ),
            );
          }),

        if (_selectedSegment != null &&
            _selectedSegment!.recipientCount == 0) ...[
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.warning50,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.warning200),
            ),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: AppColors.warning700),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'Selected segment currently has 0 recipients. Launching may result in 0 deliveries.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: AppColors.warning700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStep4VariablesAndSchedule() {
    final t = _selectedTemplate;
    if (t == null) {
      return const Center(child: Text('Select a template first'));
    }

    final indices = t.bodyVariableIndices;
    final pButtons = t.parameterizedButtons;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        // Live WhatsApp Bubble Preview
        const Text(
          'Live Message Preview',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.chatBackground(context),
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.border(context)),
          ),
          child: AppBubble(
            outbound: true,
            shadow: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (t.headerType != null) ...[
                  Text(
                    t.hasTextHeaderVariable
                        ? (t.headerText ?? '').replaceAll(
                            '{{1}}',
                            _headerTextController.text.isNotEmpty
                                ? _headerTextController.text
                                : '{{1}}',
                          )
                        : '[${t.headerType} HEADER]',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
                Text(
                  _renderPreviewBody(t),
                  style: const TextStyle(fontSize: 14, height: 1.35),
                ),
                if (t.footerText != null && t.footerText!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    t.footerText!,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppColors.subtitle(context),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        // Body Variables
        if (indices.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          const Text(
            'Template Body Variables',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.sm),
          ...List.generate(indices.length, (i) {
            final idx = indices[i];
            final sample = i < t.variables.length ? t.variables[i].sample : null;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: TextField(
                controller: _varControllers[idx],
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: 'Variable {{$idx}}',
                  hintText: sample != null ? 'Sample: $sample' : 'Enter value',
                ),
              ),
            );
          }),
        ],

        // Header Variables / Media
        if (t.hasTextHeaderVariable) ...[
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _headerTextController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Header Text Variable ({{1}})',
              hintText: 'Enter header text value',
            ),
          ),
        ],

        if (t.hasMediaHeader) ...[
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _headerMediaController,
            decoration: InputDecoration(
              labelText: '${t.headerType} Header Media URL *',
              hintText: 'https://...',
              prefixIcon: const Icon(Icons.perm_media_outlined),
            ),
          ),
          if (t.isDocumentHeader) ...[
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _headerFilenameController,
              decoration: const InputDecoration(
                labelText: 'Document Filename (optional)',
                hintText: 'brochure.pdf',
              ),
            ),
          ],
        ],

        // Button Params
        if (pButtons.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          const Text(
            'Dynamic Button Parameters',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.sm),
          ...pButtons.map((btn) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: TextField(
                controller: _buttonControllers[btn.index],
                decoration: InputDecoration(
                  labelText: btn.isCopyCode
                      ? 'Coupon Code (${btn.text})'
                      : 'URL Suffix (${btn.text})',
                  hintText: btn.isCopyCode ? 'SAVE20' : 'promo-code',
                ),
              ),
            );
          }),
        ],

        // Schedule Toggle
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Schedule for Later',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  _scheduleEnabled && _scheduledDateTime != null
                      ? 'Scheduled for ${_scheduledDateTime!.toLocal().toString().substring(0, 16)}'
                      : 'Send immediately or save as draft if disabled',
                  style: const TextStyle(fontSize: 12.5),
                ),
                value: _scheduleEnabled,
                onChanged: (val) async {
                  setState(() => _scheduleEnabled = val);
                  if (val && _scheduledDateTime == null) {
                    await _pickScheduleDateTime();
                  }
                },
              ),
              if (_scheduleEnabled) ...[
                const SizedBox(height: AppSpacing.xs),
                AppButton(
                  label: _scheduledDateTime == null
                      ? 'Pick Date & Time'
                      : 'Change Date & Time',
                  icon: Icons.schedule_rounded,
                  variant: AppButtonVariant.outline,
                  onPressed: _pickScheduleDateTime,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
