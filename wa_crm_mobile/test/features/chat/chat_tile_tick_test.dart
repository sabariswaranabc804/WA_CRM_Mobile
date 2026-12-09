import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/presentation/widgets/chat_tile.dart';

ChatConversationDataItem _makeOutboundConversation(String? status) {
  return ChatConversationDataItem(
    id: '1',
    tenantId: '5',
    channelAccountId: '4',
    contactId: '10',
    channel: 'whatsapp',
    status: 'open',
    contactName: 'Alice',
    contactPhone: '919999999999',
    lastMessageBody: 'Hello!',
    lastMessageDirection: 'outbound',
    lastMessageStatus: status,
    unreadCount: 0,
  );
}

void main() {
  testWidgets('ChatTile renders accurate outbound tick icon and color per status',
      (tester) async {
    Future<void> pumpWithStatus(String? status) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ChatTile(
              conversation: _makeOutboundConversation(status),
              onTap: () {},
            ),
          ),
        ),
      );
    }

    // sent -> single grey tick
    await pumpWithStatus('sent');
    expect(find.byIcon(Icons.done_rounded), findsOneWidget);
    expect(find.byIcon(Icons.done_all_rounded), findsNothing);

    // delivered -> double grey tick
    await pumpWithStatus('delivered');
    final deliveredIcon =
        tester.widget<Icon>(find.byIcon(Icons.done_all_rounded));
    expect(deliveredIcon.color, isNot(AppColors.tick));

    // read -> double blue tick
    await pumpWithStatus('read');
    final readIcon = tester.widget<Icon>(find.byIcon(Icons.done_all_rounded));
    expect(readIcon.color, AppColors.tick);

    // failed -> error icon
    await pumpWithStatus('failed');
    expect(find.byIcon(Icons.error_outline_rounded), findsOneWidget);
  });
}
