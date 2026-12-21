import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/services/app_version_service.dart';

/// Displays a Zepto-style update dialog with optional or force-update modes.
Future<void> showAppUpdateDialog(
  BuildContext context, {
  required AppUpdateInfo info,
  VoidCallback? onUpdatePressed,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: !info.isForceUpdate,
    builder: (ctx) => PopScope(
      canPop: !info.isForceUpdate,
      child: AppUpdateDialog(
        info: info,
        onUpdatePressed: onUpdatePressed,
      ),
    ),
  );
}

class AppUpdateDialog extends StatelessWidget {
  final AppUpdateInfo info;
  final VoidCallback? onUpdatePressed;

  const AppUpdateDialog({
    super.key,
    required this.info,
    this.onUpdatePressed,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent(context);
    final subtitle = AppColors.subtitle(context);
    final notes = info.releaseNotes?.trim();

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      icon: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.system_update_rounded,
          color: accent,
          size: 28,
        ),
      ),
      title: Text(
        info.isForceUpdate ? 'Update Required' : 'New Update Available',
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            info.isForceUpdate
                ? 'Please update BulkChat360 to continue using the app.'
                : 'A newer version of BulkChat360 is available with improvements and fixes.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.5, color: subtitle, height: 1.4),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest
                  .withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'v${info.currentVersion}',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: subtitle,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 14,
                    color: accent,
                  ),
                ),
                Text(
                  'v${info.storeVersion}',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ],
            ),
          ),
          if (notes != null && notes.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 110),
              child: SingleChildScrollView(
                child: Text(
                  notes,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.5, color: subtitle),
                ),
              ),
            ),
          ],
        ],
      ),
      actionsPadding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      actions: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
              ),
              onPressed: () {
                if (onUpdatePressed != null) {
                  onUpdatePressed!();
                } else {
                  AppVersionService.openStore(info.storeUrl);
                }
                if (!info.isForceUpdate) {
                  Navigator.of(context).pop();
                }
              },
              icon: const Icon(Icons.download_rounded, size: 18),
              label: const Text(
                'Update Now',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            if (!info.isForceUpdate) ...[
              const SizedBox(height: AppSpacing.xs),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Later'),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
