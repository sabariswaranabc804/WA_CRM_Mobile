import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_params.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_template.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/channel_account.dart';

void main() {
  group('Campaigns live API JSON parsing', () {
    test('parses live /campaigns item with string IDs and flat stats', () {
      final json = <String, dynamic>{
        'id': '10092',
        'tenant_id': '5',
        'channel': 'whatsapp',
        'channel_account_id': '4',
        'template_id': '10136',
        'contact_list_id': '90',
        'name': 'Kirush-camp',
        'template_variables': <dynamic>[],
        'template_params': <String, dynamic>{},
        'status': 'completed',
        'scheduled_at': null,
        'started_at': '2026-04-02T10:15:00.000Z',
        'completed_at': '2026-04-02T10:15:12.000Z',
        'total_recipients': 3,
        'sent_count': 3,
        'delivered_count': 2,
        'failed_count': 0,
        'created_at': '2026-04-02T10:14:00.000Z',
      };

      final campaign = Campaign.fromJson(json);

      expect(campaign.id, 10092);
      expect(campaign.channel, 'whatsapp');
      expect(campaign.channelAccountId, 4);
      expect(campaign.templateId, 10136);
      expect(campaign.contactListId, 90);
      expect(campaign.name, 'Kirush-camp');
      expect(campaign.effectiveTotal, 3);
      expect(campaign.effectiveSent, 3);
      expect(campaign.effectiveDelivered, 2);
      expect(campaign.effectiveFailed, 0);
      expect(campaign.isCompleted, isTrue);
      expect(campaign.isLive, isFalse);
      expect(campaign.canLaunch, isFalse);
      expect(campaign.canCancel, isFalse);
      expect(campaign.canDelete, isFalse);
      expect(campaign.processedCount, 3);
      expect(campaign.progressPercent, 1.0);
    });

    test('computes lifecycle flags for draft and queued campaigns', () {
      const draft = Campaign(id: 1, name: 'Draft Camp', status: 'draft');
      expect(draft.canLaunch, isTrue);
      expect(draft.canDelete, isTrue);
      expect(draft.canCancel, isFalse);
      expect(draft.isLive, isFalse);

      const sending = Campaign(id: 2, name: 'Sending Camp', status: 'sending');
      expect(sending.canLaunch, isFalse);
      expect(sending.canDelete, isFalse);
      expect(sending.canCancel, isTrue);
      expect(sending.isLive, isTrue);
    });

    test('parses live /campaigns/:id/stats and legacy stats shape', () {
      final liveStats = CampaignStats.fromJson({
        'total_recipients': 120,
        'sent_count': 80,
        'delivered_count': 75,
        'read_count': 40,
        'failed_count': 5,
      });
      expect(liveStats.effectiveTotal, 120);
      expect(liveStats.effectiveSent, 80);
      expect(liveStats.effectiveDelivered, 75);
      expect(liveStats.effectiveRead, 40);
      expect(liveStats.effectiveFailed, 5);

      final legacyStats = CampaignStats.fromJson({
        'total': 50,
        'sent': 45,
        'delivered': 42,
        'read': 30,
        'failed': 2,
      });
      expect(legacyStats.effectiveTotal, 50);
      expect(legacyStats.effectiveSent, 45);
      expect(legacyStats.effectiveDelivered, 42);
      expect(legacyStats.effectiveRead, 30);
      expect(legacyStats.effectiveFailed, 2);
    });

    test('parses live /campaigns/:id/recipients with camelCase contact fields', () {
      final recipient = CampaignRecipient.fromJson({
        'id': '10513',
        'campaign_id': '10092',
        'contact_id': '122',
        'status': 'sent',
        'message_id': '11797',
        'error_message': null,
        'contactName': 'Pugazh S',
        'contactPhone': '919786172510',
        'contactEmail': null,
      });

      expect(recipient.id, 10513);
      expect(recipient.contactId, 122);
      expect(recipient.status, 'sent');
      expect(recipient.messageId, '11797');
      expect(recipient.errorMessage, isNull);
      expect(recipient.displayName, 'Pugazh S');
      expect(recipient.displayTarget, '919786172510');
    });

    test('parses live /channel-accounts response', () {
      final account = ChannelAccount.fromJson({
        'id': '4',
        'channel': 'whatsapp',
        'label': 'Akilam Technology (+9*********5524)',
        'status': 'connected',
        'display_phone_number': '+9*********5524',
        'verified_name': 'Akilam Technology',
      });

      expect(account.id, 4);
      expect(account.isConnected, isTrue);
      expect(account.displayLabel, 'Akilam Technology (+9*********5524)');
      expect(account.displayPhone, '+9*********5524');
    });

    test('parses live flat /templates response and extracts variable indices', () {
      final tpl = CampaignTemplateOption.fromJson({
        'id': '10157',
        'name': 'welcome_offer',
        'category': 'MARKETING',
        'language': 'en',
        'body': 'Hi {{1}}, use code {{2}} today!',
        'variables': [
          {'name': 'var_1', 'type': 'text', 'sample': 'Admin'},
          {'name': 'var_2', 'type': 'text', 'sample': 'SAVE20'},
        ],
        'header_type': 'IMAGE',
        'header_media_url': 'https://example.com/banner.png',
        'footer_text': 'Reply STOP to unsubscribe',
        'buttons': [
          {'type': 'URL', 'text': 'Claim', 'url': 'https://example.com/{{1}}'},
        ],
        'status': 'approved',
      });

      expect(tpl.id, 10157);
      expect(tpl.isApproved, isTrue);
      expect(tpl.hasMediaHeader, isTrue);
      expect(tpl.bodyVariableIndices, [1, 2]);
      expect(tpl.parameterizedButtons.length, 1);
      expect(tpl.parameterizedButtons.first.isCopyCode, isFalse);
    });

    test('serializes CreateCampaignParams.toPayload() matching backend contract', () {
      const params = CreateCampaignParams(
        name: 'April Launch',
        channel: 'whatsapp',
        channelAccountId: 4,
        templateId: 10157,
        contactListId: 90,
        templateVariables: ['Alex', 'APRIL25'],
        templateParams: {
          'header_media': 'https://example.com/banner.png',
        },
        scheduledAt: '2026-04-15T10:00:00.000Z',
      );

      final payload = params.toPayload();
      expect(payload, {
        'name': 'April Launch',
        'channel': 'whatsapp',
        'channel_account_id': 4,
        'template_id': 10157,
        'contact_list_id': 90,
        'template_variables': ['Alex', 'APRIL25'],
        'template_params': {'header_media': 'https://example.com/banner.png'},
        'scheduled_at': '2026-04-15T10:00:00.000Z',
      });
    });
  });
}
