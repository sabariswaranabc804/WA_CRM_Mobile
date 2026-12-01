import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_contact_info.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';

void main() {
  group('ChatThreadResponse JSON parsing', () {
    test('parses real /conversations/7/thread payload with messages, notes, templates, flows, and images', () {
      final jsonPayload = {
        'success': true,
        'data': [
          {
            'entry_type': 'message',
            'id': '1796',
            'tenant_id': '5',
            'conversation_id': '7',
            'direction': 'inbound',
            'sender_type': 'customer',
            'sender_id': null,
            'content_type': 'text',
            'body': 'APPROVE',
            'template_id': null,
            'provider_message_id': 'wamid.btn1',
            'status': 'delivered',
            'error_message': null,
            'metadata': {
              'whatsapp_message_type': 'button',
              'context': {'from': '917845865524', 'id': 'wamid.parent1'},
              'button': {'payload': 'APPROVE', 'text': 'APPROVE'},
            },
            'created_at': '2026-11-19T12:35:14.000Z',
          },
          {
            'entry_type': 'message',
            'id': '11927',
            'tenant_id': '5',
            'conversation_id': '7',
            'direction': 'outbound',
            'sender_type': 'agent',
            'sender_id': '7',
            'content_type': 'template',
            'body': 'explore the free trial and other programs',
            'template_id': '10135',
            'provider_message_id': 'wamid.tpl1',
            'status': 'read',
            'error_message': null,
            'metadata': {
              'template_send': {
                'header_type': 'IMAGE',
                'header_media_id': '29483821947880028',
                'header_media_url': 'https://cloud-s3.akilamtechnology.com/image.jpg',
              },
            },
            'created_at': '2026-11-24T10:05:12.790Z',
            'template': {
              'id': '10135',
              'name': 'crm_finance',
              'header_type': 'IMAGE',
              'header_text': null,
              'header_media_url': 'https://scontent.whatsapp.net/expired.jpg',
              'footer_text': null,
              'buttons': [
                {
                  'type': 'PHONE_NUMBER',
                  'text': 'Call us',
                  'phone_number': '+916382169984',
                },
              ],
            },
          },
          {
            'entry_type': 'message',
            'id': '11789',
            'tenant_id': '5',
            'conversation_id': '7',
            'direction': 'outbound',
            'sender_type': 'agent',
            'sender_id': '7',
            'content_type': 'text',
            'body': 'Please select your course below:',
            'template_id': null,
            'provider_message_id': 'wamid.flow1',
            'status': 'read',
            'metadata': {
              'whatsapp_message_type': 'interactive',
              'interactive_type': 'flow',
              'flow_id': '13',
            },
            'created_at': '2026-11-23T05:51:02.558Z',
          },
          {
            'entry_type': 'note',
            'id': '1',
            'conversation_id': '7',
            'author_user_id': '7',
            'author_name': 'Social Team',
            'body': '2 dayts',
            'created_at': '2026-11-25T07:39:53.986Z',
          },
          {
            'entry_type': 'message',
            'id': '11993',
            'tenant_id': '5',
            'conversation_id': '7',
            'direction': 'outbound',
            'sender_type': 'agent',
            'sender_id': '7',
            'content_type': 'image',
            'body': null,
            'status': 'read',
            'metadata': {
              'image': {
                'id': '1133766389404774',
                'mime_type': 'image/jpeg',
                'filename': 'WhatsApp Image.jpeg',
              },
            },
            'created_at': '2026-11-25T07:43:08.452Z',
          },
        ],
        'pagination': {
          'page': 1,
          'limit': 50,
          'total': 289,
          'totalPages': 6,
        },
      };

      final parsed = ChatThreadResponse.fromJson(jsonPayload);

      expect(parsed.success, isTrue);
      expect(parsed.data.length, equals(5));
      expect(parsed.pagination?.total, equals(289));
      expect(parsed.pagination?.totalPages, equals(6));

      // 1. Button reply with quoted context
      final btnReply = parsed.data[0];
      expect(btnReply.isInbound, isTrue);
      expect(btnReply.isButtonReply, isTrue);
      expect(btnReply.quotedProviderMessageId, equals('wamid.parent1'));

      // 2. Template with persistent S3 header media URL & phone button
      final tplMsg = parsed.data[1];
      expect(tplMsg.isOutbound, isTrue);
      expect(tplMsg.isRead, isTrue);
      expect(
        tplMsg.templateHeaderMediaUrl,
        equals('https://cloud-s3.akilamtechnology.com/image.jpg'),
      );
      expect(tplMsg.template?.buttons.first.type, equals('PHONE_NUMBER'));
      expect(tplMsg.template?.buttons.first.phoneNumber, equals('+916382169984'));

      // 3. Interactive flow message
      final flowMsg = parsed.data[2];
      expect(flowMsg.isInteractiveFlow, isTrue);

      // 4. Internal note
      final note = parsed.data[3];
      expect(note.isNote, isTrue);
      expect(note.isOutbound, isFalse);
      expect(note.displayAuthor, equals('Social Team'));
      expect(note.body, equals('2 dayts'));

      // 5. Outbound image with null body
      final imgMsg = parsed.data[4];
      expect(imgMsg.contentType, equals('image'));
      expect(imgMsg.mediaFilename, equals('WhatsApp Image.jpeg'));
      expect(imgMsg.displayBody, equals('Photo'));
    });

    test('parses ChatContactInfo with both string tags and map tag objects', () {
      final infoWithObjects = ChatContactInfo.fromJson({
        'id': 126,
        'full_name': 'Nithya',
        'phone': '919942355499',
        'tags': [
          {'id': 1, 'name': 'vip'},
          'follow-up',
        ],
      });

      expect(infoWithObjects.id, equals('126'));
      expect(infoWithObjects.fullName, equals('Nithya'));
      expect(infoWithObjects.tags, equals(['vip', 'follow-up']));
    });
  });
}
