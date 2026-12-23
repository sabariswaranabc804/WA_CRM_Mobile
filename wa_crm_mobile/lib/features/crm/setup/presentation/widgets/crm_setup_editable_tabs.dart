import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/setup/domain/models/crm_setup_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Editable Lookup Tab (reused for both Lead Sources & Document Types).
class CrmEditableLookupTab extends StatefulWidget {
  final List<CrmLookupItem> initialItems;
  final bool allowAdd;
  final String addHint;
  final Future<void> Function(List<CrmLookupItem> items) onSave;
  final Future<void> Function() onRefresh;

  const CrmEditableLookupTab({
    super.key,
    required this.initialItems,
    this.allowAdd = false,
    this.addHint = 'Add custom source',
    required this.onSave,
    required this.onRefresh,
  });

  @override
  State<CrmEditableLookupTab> createState() => _CrmEditableLookupTabState();
}

class _CrmEditableLookupTabState extends State<CrmEditableLookupTab> {
  final _addCtrl = TextEditingController();
  late List<CrmLookupItem> _items;
  bool _dirty = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _items = [...widget.initialItems];
  }

  @override
  void didUpdateWidget(covariant CrmEditableLookupTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_dirty && oldWidget.initialItems != widget.initialItems) {
      _items = [...widget.initialItems];
    }
  }

  @override
  void dispose() {
    _addCtrl.dispose();
    super.dispose();
  }

  void _addCustom() {
    final label = _addCtrl.text.trim();
    if (label.isEmpty) return;
    final key = label.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    setState(() {
      _items = [
        ..._items,
        CrmLookupItem(key: key, label: label, active: true, builtIn: false),
      ];
      _addCtrl.clear();
      _dirty = true;
    });
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await widget.onSave(_items);
      if (!mounted) return;
      setState(() => _dirty = false);
      showAppSnack(context, 'Changes saved');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          if (widget.allowAdd) ...[
            Row(
              children: [
                Expanded(child: AppInput(controller: _addCtrl, hint: widget.addHint)),
                const SizedBox(width: AppSpacing.sm),
                SizedBox(
                  height: 48,
                  child: FilledButton(
                    onPressed: _addCustom,
                    child: const Text('Add'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          ...List.generate(_items.length, (i) {
            final item = _items[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: AppCard(
                margin: EdgeInsets.zero,
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        key: ValueKey('${item.key}-label'),
                        initialValue: item.label,
                        decoration: InputDecoration(
                          labelText: item.key,
                          border: const OutlineInputBorder(),
                          isDense: true,
                        ),
                        onChanged: (v) {
                          _items[i] = item.copyWith(label: v);
                          if (!_dirty) setState(() => _dirty = true);
                        },
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Switch(
                      value: item.active,
                      onChanged: (v) => setState(() {
                        _items[i] = item.copyWith(active: v);
                        _dirty = true;
                      }),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: AppSpacing.md),
          _SaveDiscardBar(
            isDirty: _dirty,
            isSaving: _saving,
            onDiscard: () => setState(() {
              _items = [...widget.initialItems];
              _dirty = false;
            }),
            onSave: _save,
          ),
        ],
      ),
    );
  }
}

/// Editable Lead Status Labels tab (`new`, `contacted`, `qualified`, `unqualified`).
class CrmEditableStatusLabelsTab extends StatefulWidget {
  final Map<String, String> initialLabels;
  final Future<void> Function(Map<String, String> labels) onSave;
  final Future<void> Function() onRefresh;

  const CrmEditableStatusLabelsTab({
    super.key,
    required this.initialLabels,
    required this.onSave,
    required this.onRefresh,
  });

  @override
  State<CrmEditableStatusLabelsTab> createState() =>
      _CrmEditableStatusLabelsTabState();
}

class _CrmEditableStatusLabelsTabState
    extends State<CrmEditableStatusLabelsTab> {
  static const _keys = ['new', 'contacted', 'qualified', 'unqualified'];
  late Map<String, TextEditingController> _ctrls;
  bool _dirty = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _ctrls = {
      for (final k in _keys)
        k: TextEditingController(
          text: widget.initialLabels[k] ?? k[0].toUpperCase() + k.substring(1),
        ),
    };
  }

  @override
  void dispose() {
    for (final c in _ctrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await widget.onSave({
        for (final k in _keys) k: _ctrls[k]!.text.trim(),
      });
      if (!mounted) return;
      setState(() => _dirty = false);
      showAppSnack(context, 'Status labels saved');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          ..._keys.map(
            (k) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: AppInput(
                controller: _ctrls[k]!,
                label: k.toUpperCase(),
                onChanged: (_) {
                  if (!_dirty) setState(() => _dirty = true);
                },
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _SaveDiscardBar(
            isDirty: _dirty,
            isSaving: _saving,
            onDiscard: () => setState(() {
              for (final k in _keys) {
                _ctrls[k]!.text = widget.initialLabels[k] ??
                    k[0].toUpperCase() + k.substring(1);
              }
              _dirty = false;
            }),
            onSave: _save,
          ),
        ],
      ),
    );
  }
}

/// Editable Lost & Unqualified Reasons tab.
class CrmEditableReasonsTab extends StatefulWidget {
  final List<String> initialLostReasons;
  final List<String> initialUnqualifiedReasons;
  final Future<void> Function({
    required List<String> lostReasons,
    required List<String> unqualifiedReasons,
  }) onSave;
  final Future<void> Function() onRefresh;

  const CrmEditableReasonsTab({
    super.key,
    required this.initialLostReasons,
    required this.initialUnqualifiedReasons,
    required this.onSave,
    required this.onRefresh,
  });

  @override
  State<CrmEditableReasonsTab> createState() => _CrmEditableReasonsTabState();
}

class _CrmEditableReasonsTabState extends State<CrmEditableReasonsTab> {
  final _lostCtrl = TextEditingController();
  final _unqualCtrl = TextEditingController();
  late List<String> _lost;
  late List<String> _unqual;
  bool _dirty = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _lost = [...widget.initialLostReasons];
    _unqual = [...widget.initialUnqualifiedReasons];
  }

  @override
  void dispose() {
    _lostCtrl.dispose();
    _unqualCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await widget.onSave(lostReasons: _lost, unqualifiedReasons: _unqual);
      if (!mounted) return;
      setState(() => _dirty = false);
      showAppSnack(context, 'Reasons saved');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          _reasonSection(
            title: 'Deal Lost Reasons',
            ctrl: _lostCtrl,
            items: _lost,
            onAdd: (v) => setState(() {
              _lost = [..._lost, v];
              _dirty = true;
            }),
            onRemove: (i) => setState(() {
              _lost = [..._lost]..removeAt(i);
              _dirty = true;
            }),
          ),
          const SizedBox(height: AppSpacing.lg),
          _reasonSection(
            title: 'Lead Unqualified Reasons',
            ctrl: _unqualCtrl,
            items: _unqual,
            onAdd: (v) => setState(() {
              _unqual = [..._unqual, v];
              _dirty = true;
            }),
            onRemove: (i) => setState(() {
              _unqual = [..._unqual]..removeAt(i);
              _dirty = true;
            }),
          ),
          const SizedBox(height: AppSpacing.lg),
          _SaveDiscardBar(
            isDirty: _dirty,
            isSaving: _saving,
            onDiscard: () => setState(() {
              _lost = [...widget.initialLostReasons];
              _unqual = [...widget.initialUnqualifiedReasons];
              _dirty = false;
            }),
            onSave: _save,
          ),
        ],
      ),
    );
  }

  Widget _reasonSection({
    required String title,
    required TextEditingController ctrl,
    required List<String> items,
    required ValueChanged<String> onAdd,
    required ValueChanged<int> onRemove,
  }) {
    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(child: AppInput(controller: ctrl, hint: 'Add reason…')),
              const SizedBox(width: AppSpacing.sm),
              SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: () {
                    final v = ctrl.text.trim();
                    if (v.isEmpty) return;
                    ctrl.clear();
                    onAdd(v);
                  },
                  child: const Text('Add'),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: List.generate(
              items.length,
              (i) => InputChip(
                label: Text(items[i]),
                onDeleted: () => onRemove(i),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SaveDiscardBar extends StatelessWidget {
  final bool isDirty;
  final bool isSaving;
  final VoidCallback onDiscard;
  final VoidCallback onSave;

  const _SaveDiscardBar({
    required this.isDirty,
    required this.isSaving,
    required this.onDiscard,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 46,
            child: OutlinedButton(
              onPressed: isDirty && !isSaving ? onDiscard : null,
              child: const Text('Discard'),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: SizedBox(
            height: 46,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.accent(context),
              ),
              onPressed: isDirty && !isSaving ? onSave : null,
              child: isSaving
                  ? AppLoader.inline()
                  : const Text('Save changes'),
            ),
          ),
        ),
      ],
    );
  }
}
