import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/settings/presentation/controllers/settings_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ChannelsScreen extends ConsumerWidget {
  const ChannelsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channels = ref.watch(settingsControllerProvider).channels;
    final subtitleColor = AppColors.subtitle(context);

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: const Text('WhatsApp Channels'),
      ),
      body: channels.isEmpty
          ? const AppEmptyState(
              icon: Icons.hub_outlined,
              title: 'No Connected Channels',
              message: 'Connect WhatsApp Cloud API phone numbers in the Web Admin Console.',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.lg),
              itemCount: channels.length,
              separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (ctx, idx) {
                final ch = channels[idx];
                final isConnected = ch.status.toLowerCase() == 'connected';

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: isConnected ? AppColors.primary50 : AppColors.slate200,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.chat_outlined,
                                color: isConnected ? AppColors.primary500 : AppColors.neutral,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ch.verifiedName ?? ch.name,
                                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                                  ),
                                  Text(ch.phoneNumber, style: TextStyle(fontSize: 13, color: subtitleColor)),
                                ],
                              ),
                            ),
                            AppBadge(
                              label: ch.status.toUpperCase(),
                              color: isConnected ? AppColors.success : AppColors.danger,
                            ),
                          ],
                        ),
                        if (ch.qualityRating != null) ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text('Quality Rating: ', style: TextStyle(fontSize: 12, color: subtitleColor)),
                              Text(
                                ch.qualityRating!.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
