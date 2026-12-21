import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import 'app_sheet.dart';

/// Option item for [showAppSelectSheet].
class AppSelectOption<T> {
  final T value;
  final String label;
  final String? subtitle;
  final IconData? icon;

  const AppSelectOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.icon,
  });
}

/// Shows a modern, rounded, optionally searchable modal bottom sheet picker
/// replacing tall edge-to-edge [PopupMenuButton] dropdowns.
Future<T?> showAppSelectSheet<T>(
  BuildContext context, {
  required String title,
  required List<AppSelectOption<T>> options,
  T? selectedValue,
  bool? searchable,
  String searchHint = 'Search options...',
}) {
  final showSearch = searchable ?? options.length > 6;
  return showAppBottomSheet<T>(
    context,
    builder: (_) => _AppSelectSheetBody<T>(
      title: title,
      options: options,
      selectedValue: selectedValue,
      showSearch: showSearch,
      searchHint: searchHint,
    ),
  );
}

class _AppSelectSheetBody<T> extends StatefulWidget {
  final String title;
  final List<AppSelectOption<T>> options;
  final T? selectedValue;
  final bool showSearch;
  final String searchHint;

  const _AppSelectSheetBody({
    required this.title,
    required this.options,
    required this.selectedValue,
    required this.showSearch,
    required this.searchHint,
  });

  @override
  State<_AppSelectSheetBody<T>> createState() => _AppSelectSheetBodyState<T>();
}

class _AppSelectSheetBodyState<T> extends State<_AppSelectSheetBody<T>> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent(context);
    final q = _query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? widget.options
        : widget.options
            .where(
              (o) =>
                  o.label.toLowerCase().contains(q) ||
                  (o.subtitle?.toLowerCase().contains(q) ?? false),
            )
            .toList();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.72,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppSheetGrabber(),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.md,
                  AppSpacing.sm,
                  AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              if (widget.showSearch)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    0,
                    AppSpacing.lg,
                    AppSpacing.sm,
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: widget.searchHint,
                      prefixIcon: const Icon(Icons.search_rounded, size: 20),
                      isDense: true,
                      filled: true,
                      fillColor: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest
                          .withValues(alpha: 0.45),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              const Divider(height: 1),
              Flexible(
                child: filtered.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(AppSpacing.xxl),
                        child: Text(
                          'No matching options',
                          style: TextStyle(color: AppColors.subtitle(context)),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.xs,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (ctx, i) {
                          final opt = filtered[i];
                          final isSelected = opt.value == widget.selectedValue;
                          return ListTile(
                            leading: opt.icon != null
                                ? Icon(
                                    opt.icon,
                                    size: 20,
                                    color: isSelected
                                        ? accent
                                        : AppColors.subtitle(ctx),
                                  )
                                : null,
                            title: Text(
                              opt.label,
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected ? accent : null,
                              ),
                            ),
                            subtitle: opt.subtitle != null
                                ? Text(
                                    opt.subtitle!,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.subtitle(ctx),
                                    ),
                                  )
                                : null,
                            trailing: isSelected
                                ? Icon(Icons.check_rounded, color: accent)
                                : null,
                            tileColor: isSelected
                                ? accent.withValues(alpha: 0.08)
                                : null,
                            onTap: () => Navigator.of(ctx).pop(opt.value),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

