
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

class FilterOption {
  final String name;
  final String value;

  const FilterOption({
    required this.name,
    required this.value,
  });
}

class AppFilterBar extends StatelessWidget {
  final List<FilterOption> options;
  final String selected;
  final ValueChanged<String> onSelected;

  const AppFilterBar({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);

    return Container(
      color: AppColors.surface(context),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: SizedBox(
        height: 36,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: options.length,
          separatorBuilder: (_, _) =>
              const SizedBox(width: AppSpacing.sm),
          itemBuilder: (_, index) {
            final option = options[index];
            final isSelected = option.value == selected;

            final selectedBg = isDark
                ? accent.withValues(alpha: 0.22)
                : AppColors.primary50;

            final unselectedBg =
                isDark ? AppColors.gray900 : Colors.white;

            return ChoiceChip(
              label: Text(
                option.name,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected
                      ? FontWeight.w700
                      : FontWeight.w500,
                  color: isSelected
                      ? accent
                      : AppColors.subtitle(context),
                ),
              ),
              selected: isSelected,
              showCheckmark: false,
              backgroundColor: unselectedBg,
              selectedColor: selectedBg,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(AppRadius.pill),
                side: BorderSide(
                  color: isSelected
                      ? accent.withValues(alpha: 0.45)
                      : AppColors.border(context),
                ),
              ),
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 2,
              ),
              onSelected: (_) {
                if (!isSelected) {
                  onSelected(option.value);
                }
              },
            );
          },
        ),
      ),
    );
  }
}
