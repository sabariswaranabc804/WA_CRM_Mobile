import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template_params.dart';

void main() {
  group('Templates live API JSON parsing & serialization', () {
    test('parses live flat /templates response with FLOW button and variables',
        () {
      final json = <String, dynamic>{
        'id': '10162',
        'tenant_id': '5',
        'channel': 'whatsapp',
        'name': 'bc360_chitfund_nov26_02_demo',
        'category': 'MARKETING',
        'language': 'en',
        'body': 'Great choice {{1}}! Tap below to open.',
        'subject': null,
        'variables': [
          {'name': 'customer_name', 'type': 'text', 'sample': 'Admin'},
        ],
        'header_type': 'TEXT',
        'header_text': 'Welcome {{1}}',
        'header_sample': 'Akilam',
        'header_media_url': null,
        'footer_text': 'Reply STOP to unsubscribe',
        'buttons': [
          {
            'type': 'FLOW',
            'text': 'DEMO FORM',
            'flow_id': 10024,
            'flow_action': 'navigate',
            'navigate_screen': 'Welcome',
            'flow_external_id': '1620910525983863',
          },
        ],
        'external_template_id': null,
        'status': 'draft',
        'rejection_reason': null,
        'created_at': '2026-11-30T15:55:05.433Z',
      };

      final t = MessageTemplate.fromJson(json);

      expect(t.id, 10162);
      expect(t.channel, 'whatsapp');
      expect(t.bodyText, 'Great choice {{1}}! Tap below to open.');
      expect(t.headerText, 'Welcome {{1}}');
      expect(t.footerText, 'Reply STOP to unsubscribe');
      expect(t.effectiveHeaderType, 'TEXT');
      expect(t.headerHasVariable, isTrue);
      expect(t.renderedBodyPreview, 'Great choice Admin! Tap below to open.');
      expect(t.parameterCount, 2); // Header {{1}} + Body {{1}}
      expect(t.effectiveButtons.length, 1);
      expect(t.effectiveButtons.first.flowId, '10024');
      expect(t.canEdit, isTrue);
      expect(t.canSubmit, isTrue);
      expect(t.canCheckStatus, isFalse);
    });

    test('supports legacy Meta components[] payload fallback', () {
      final t = MessageTemplate.fromJson({
        'id': 99,
        'name': 'legacy_tpl',
        'status': 'APPROVED',
        'components': [
          {'type': 'HEADER', 'format': 'TEXT', 'text': 'Hello'},
          {'type': 'BODY', 'text': 'Order {{1}} shipped'},
          {'type': 'FOOTER', 'text': 'Thanks'},
        ],
      });

      expect(t.effectiveHeaderType, 'TEXT');
      expect(t.headerText, 'Hello');
      expect(t.bodyText, 'Order {{1}} shipped');
      expect(t.footerText, 'Thanks');
      expect(t.isApproved, isTrue);
      expect(t.canEdit, isFalse);
    });

    test('computes rejection & pending workflow flags', () {
      const rejected = MessageTemplate(
        id: 1,
        name: 'rej',
        channel: 'whatsapp',
        status: 'rejected',
        rejectionReason: 'INCORRECT_CATEGORY',
      );
      expect(rejected.canEdit, isTrue);
      expect(rejected.canSubmit, isTrue);
      expect(rejected.canCheckStatus, isFalse);

      const pending = MessageTemplate(
        id: 2,
        name: 'pend',
        channel: 'whatsapp',
        status: 'pending',
      );
      expect(pending.canEdit, isFalse);
      expect(pending.canSubmit, isFalse);
      expect(pending.canCheckStatus, isTrue);
    });

    test('normalizes WhatsApp name and omits channel in PATCH payload', () {
      expect(
        TemplateUpsertParams.normalizeWhatsAppName('Order Update!! 2026'),
        'order_update_2026',
      );

      const params = TemplateUpsertParams(
        name: 'Order Promo 1',
        channel: 'whatsapp',
        category: 'MARKETING',
        language: 'en',
        body: 'Hi {{1}}',
        variables: [TemplateVariable(name: 'var_1', sample: 'Asha')],
        headerType: 'IMAGE',
        headerMediaUrl: 'https://example.com/img.png',
        footerText: 'Stop',
        buttons: [
          TemplateButton(
            type: 'URL',
            text: 'Shop',
            url: 'https://example.com/{{1}}',
            urlExample: 'SALE',
          ),
        ],
      );

      final createPayload = params.toCreatePayload();
      expect(createPayload['channel'], 'whatsapp');
      expect(createPayload['name'], 'order_promo_1');
      expect(createPayload['header_type'], 'IMAGE');
      expect(createPayload['header_media_url'], 'https://example.com/img.png');

      final updatePayload = params.toUpdatePayload();
      expect(updatePayload.containsKey('channel'), isFalse);
      expect(updatePayload['name'], 'order_promo_1');
    });

    test('parses TemplateSyncResult and WhatsappFlowOption cleanly', () {
      final sync = TemplateSyncResult.fromJson({
        'imported': 4,
        'updated': 12,
        'skipped': 1,
      });
      expect(sync.summaryMessage, 'Synced with Meta — 4 imported, 12 updated, 1 skipped.');

      final flow = WhatsappFlowOption.fromJson({
        'id': '10024',
        'name': 'Lead Form',
        'status': 'PUBLISHED',
        'screens': [
          {'id': 'Welcome', 'title': 'Welcome Screen'},
        ],
      });
      expect(flow.id, '10024');
      expect(flow.isSelectable, isTrue);
      expect(flow.screens.first.id, 'Welcome');
    });
  });
}
