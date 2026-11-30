import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';

void main() {
  group('ChatConversation JSON parsing', () {
    test('correctly parses user API payload item with string IDs and string/bool fields', () {
      final jsonPayload = {
        'id': '27',
        'tenant_id': '5',
        'channel_account_id': '4',
        'contact_id': '126',
        'channel': 'whatsapp',
        'status': 'open',
        'assigned_to': null,
        'last_message_at': '2026-11-27T09:52:38.003Z',
        'last_customer_message_at': '2026-11-24T06:24:01.000Z',
        'unread_count': 0,
        'within_session_window': false,
        'contact_name': 'nithya',
        'contact_phone': '919942355499',
        'contact_email': 'nithya@gmail.com',
        'last_message_body': 'Hello nithya 👋',
        'last_message_content_type': 'template',
        'last_message_direction': 'outbound',
      };

      final item = ChatConversationDataItem.fromJson(jsonPayload);

      expect(item.id, equals('27'));
      expect(item.contactId, equals('126'));
      expect(item.assignedTo, isNull);
      expect(item.channel, equals('whatsapp'));
      expect(item.status, equals('open'));
      expect(item.withinSessionWindow, isFalse);
      expect(item.contactName, equals('nithya'));
      expect(item.lastMessageBody, equals('Hello nithya 👋'));
    });

    test('correctly parses full conversation response envelope with list of items', () {
      final envelope = {
        'success': true,
        'data': [
          {
            'id': '105',
            'tenant_id': '1',
            'channel_account_id': '2',
            'contact_id': '200',
            'channel': 'whatsapp',
            'status': 'open',
            'assigned_to': '42',
            'unread_count': 5,
            'within_session_window': true,
            'contact_phone': '919876543210',
            'contact_name': 'Aarav Patel',
            'last_message_body': 'Hi, is the festive bundle still available?',
          }
        ],
      };

      final conversation = ChatConversation.fromJson(envelope);

      expect(conversation.success, isTrue);
      expect(conversation.data.length, equals(1));
      final first = conversation.data.first;
      expect(first.id, equals('105'));
      expect(first.contactId, equals('200'));
      expect(first.assignedTo, equals('42'));
      expect(first.unreadCount, equals(5));
      expect(first.withinSessionWindow, isTrue);
      expect(first.contactName, equals('Aarav Patel'));
    });
  });
}
