import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact_params.dart';
import 'package:wa_crm_mobile/features/segments/domain/models/contact_list.dart';

void main() {
  group('Contacts & Segments Live API JSON Parsing', () {
    test('parses live /contacts payload with data.contacts, total, string IDs, and string tags', () {
      final jsonPayload = {
        'contacts': [
          {
            'id': '264',
            'tenant_id': '5',
            'full_name': 'Akshaya Anbalagan',
            'phone': '9655906807',
            'email': 'anbuakshaya782@gmail.com',
            'instagram_handle': null,
            'attributes': {},
            'opted_out_whatsapp': false,
            'is_active': true,
            'created_at': '2026-09-19T09:46:39.773Z',
            'tags': ['cloudwebinar_reg'],
            'field_access': {
              'reveal': 'none',
              'revealed': false,
              'phone': 'full',
              'email': 'full',
            },
          },
        ],
        'total': 41,
        'limit': 15,
        'offset': 0,
      };

      final parsed = ContactsPagedResponse.fromJson(jsonPayload);
      expect(parsed.total, equals(41));
      expect(parsed.contacts.length, equals(1));

      final contact = parsed.contacts.first;
      expect(contact.id, equals('264'));
      expect(contact.displayName, equals('Akshaya Anbalagan'));
      expect(contact.optedOut, isFalse);
      expect(contact.tags, equals(['cloudwebinar_reg']));
      expect(contact.fieldAccess?.phone, equals('full'));
    });

    test('UpdateContactParams.toSafePayload strips masked and empty values', () {
      const params = UpdateContactParams(
        fullName: 'Updated Name',
        phone: '9655***807',
        email: '',
        tags: ['vip'],
      );

      final safe = params.toSafePayload();
      expect(safe['full_name'], equals('Updated Name'));
      expect(safe.containsKey('phone'), isFalse);
      expect(safe.containsKey('email'), isFalse);
      expect(safe['tags'], equals(['vip']));
    });

    test('parses live /contacts/lists and /contacts/lists/:id/preview payloads', () {
      final listJson = {
        'id': '89',
        'tenant_id': '5',
        'name': 'CRM_FINANCE',
        'type': 'dynamic',
        'filter_rules': {
          'operator': 'AND',
          'conditions': [
            {'field': 'tag', 'operator': 'equals', 'value': 'chits'},
          ],
        },
        'member_count': 10,
      };

      final list = ContactList.fromJson(listJson);
      expect(list.id, equals(89));
      expect(list.isDynamic, isTrue);
      expect(list.recipientCount, equals(10));

      final previewJson = {
        'totalMatched': 4,
        'contacts': [
          {'id': '264', 'full_name': 'Akshaya Anbalagan', 'phone': '9655906807'},
        ],
      };

      final preview = SegmentPreview.fromJson(previewJson);
      expect(preview.count, equals(4));
      expect(preview.recipients.length, equals(1));
      expect(preview.recipients.first['full_name'], equals('Akshaya Anbalagan'));
    });
  });
}
