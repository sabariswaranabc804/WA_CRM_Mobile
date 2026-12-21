import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Confirm',
  String cancelLabel = 'Cancel',
  bool destructive = false,
  IconData? icon,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      icon: icon == null
          ? null
          : Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: destructive
                    ? AppColors.danger50
                    : AppColors.accent(dialogContext).withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: destructive
                    ? AppColors.danger
                    : AppColors.accent(dialogContext),
                size: 26,
              ),
            ),
      title: Text(
        title,
        textAlign: icon == null ? TextAlign.start : TextAlign.center,
      ),
      content: Text(
        message,
        textAlign: icon == null ? TextAlign.start : TextAlign.center,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(cancelLabel),
        ),
        FilledButton(
          style: destructive
              ? FilledButton.styleFrom(
                  backgroundColor: AppColors.dangerStrong,
                  foregroundColor: Colors.white,
                )
              : null,
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}

Future<String?> showTextPromptDialog(
  BuildContext context, {
  required String title,
  String? initialValue,
  String? hint,
  String? footnote,
  String confirmLabel = 'Save',
  String? resetLabel,
  TextInputType? keyboardType,
}) {
  final controller = TextEditingController(text: initialValue);

  return showDialog<String?>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            autofocus: true,
            keyboardType: keyboardType,
            autocorrect: false,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              hintText: hint,
            ),
          ),
          if (footnote != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(footnote, style: const TextStyle(fontSize: 11.5)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Cancel'),
        ),
        if (resetLabel != null)
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, ''),
            child: Text(resetLabel),
          ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, controller.text),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
}
