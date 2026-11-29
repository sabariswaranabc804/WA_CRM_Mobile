import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/settings/presentation/controllers/settings_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(settingsControllerProvider);
    final subtitleColor = AppColors.subtitle(context);

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (state.notifications.isNotEmpty)
            TextButton(
              onPressed: () {
                ref.read(settingsControllerProvider.notifier).markAllNotificationsRead();
              },
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: state.notifications.isEmpty
          ? const AppEmptyState(
              icon: Icons.notifications_none_rounded,
              title: 'No Notifications',
              message: 'You are all caught up!',
            )
          : ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              itemCount: state.notifications.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (ctx, idx) {
                final n = state.notifications[idx];
                return ListTile(
                  leading: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: n.isRead
                          ? AppColors.slate200.withValues(alpha: 0.5)
                          : AppColors.primary50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.notifications_outlined,
                      color: n.isRead ? AppColors.neutral : AppColors.primary500,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    n.title,
                    style: TextStyle(
                      fontWeight: n.isRead ? FontWeight.w500 : FontWeight.w700,
                      fontSize: 14.5,
                    ),
                  ),
                  subtitle: Text(
                    n.message,
                    style: TextStyle(fontSize: 13, color: subtitleColor),
                  ),
                  onTap: () {
                    if (!n.isRead) {
                      ref.read(settingsControllerProvider.notifier).markNotificationRead(n.id);
                    }
                  },
                );
              },
            ),
    );
  }
}
