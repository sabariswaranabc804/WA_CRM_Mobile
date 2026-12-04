import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
import 'package:wa_crm_mobile/features/chat/presentation/widgets/chat_message_bubble.dart';
import 'package:wa_crm_mobile/features/chat/presentation/widgets/chat_template_send_sheet.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/shared/widgets/app_button.dart';
import 'package:wa_crm_mobile/shared/widgets/app_sheet.dart';

class _FakeTemplatesRepository extends TemplatesRepository {
  final List<MessageTemplate> items;

  _FakeTemplatesRepository(this.items) : super(apiClient: ApiClient(Dio()));

  @override
  Future<List<MessageTemplate>> listTemplates({
    String? channel,
    String? category,
    String? status,
    String? search,
  }) async {
    return items;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ChatMessageBubble template rendering', () {
    ChatThreadEntry sampleTemplateEntry() => ChatThreadEntry(
          id: 'msg-tpl-1',
          conversationId: 'conv-1',
          direction: 'outbound',
          contentType: 'template',
          status: 'read',
          body: 'Hi Asha, your order #4821 has shipped!',
          createdAt: '2026-12-04T09:15:00.000Z',
          template: const ChatTemplatePayload(
            id: '10',
            name: 'order_shipped_alert',
            headerType: 'TEXT',
            headerText: 'Shipping Update',
            footerText: 'Reply STOP to opt out',
            buttons: [
              ChatTemplateButton(
                type: 'URL',
                text: 'Track Order',
                url: 'https://example.com/track/4821',
              ),
              ChatTemplateButton(
                type: 'COPY_CODE',
                text: 'Copy Promo Code',
                urlExample: 'SAVE20',
              ),
              ChatTemplateButton(
                type: 'FLOW',
                text: 'Schedule Delivery',
              ),
              ChatTemplateButton(
                type: 'QUICK_REPLY',
                text: 'Need Help',
              ),
            ],
          ),
        );

    for (final brightness in [Brightness.light, Brightness.dark]) {
      testWidgets(
          'renders header, body, footer and interactive buttons in ${brightness.name} theme',
          (tester) async {
        final theme = ThemeData(
          brightness: brightness,
          useMaterial3: true,
        );

        await tester.pumpWidget(
          ProviderScope(
            child: MaterialApp(
              theme: theme,
              home: Scaffold(
                body: ListView(
                  children: [
                    ChatMessageBubble(entry: sampleTemplateEntry()),
                  ],
                ),
              ),
            ),
          ),
        );

        expect(find.text('order shipped alert'), findsOneWidget);
        expect(find.text('Shipping Update'), findsOneWidget);
        expect(
          find.text('Hi Asha, your order #4821 has shipped!'),
          findsOneWidget,
        );
        expect(find.text('Reply STOP to opt out'), findsOneWidget);
        expect(find.text('Track Order'), findsOneWidget);
        expect(find.text('Copy Promo Code'), findsOneWidget);
        expect(find.text('Schedule Delivery'), findsOneWidget);
        expect(find.text('Need Help'), findsOneWidget);
        expect(find.byIcon(Icons.dynamic_form_outlined), findsOneWidget);
        expect(find.byIcon(Icons.copy_rounded), findsOneWidget);
      });
    }

    testWidgets('tapping COPY_CODE copies urlExample code and shows snackbar',
        (tester) async {
      String? copiedText;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copiedText = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: ChatMessageBubble(entry: sampleTemplateEntry()),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Copy Promo Code'));
      await tester.pump();

      expect(copiedText, 'SAVE20');
      expect(find.text('Code copied to clipboard'), findsOneWidget);
    });
  });

  group('ChatTemplateSendSheet modern composer & preview', () {
    final approvedTemplates = [
      const MessageTemplate(
        id: 101,
        name: 'welcome_offer',
        category: 'MARKETING',
        language: 'en',
        status: 'approved',
        headerType: 'TEXT',
        rawHeaderText: 'Welcome aboard!',
        body: 'Hello {{1}}, enjoy {{2}} off your first order.',
        rawFooterText: 'Valid this week',
        buttons: [
          TemplateButton(
            type: 'URL',
            text: 'Shop Now',
            url: 'https://example.com',
          ),
          TemplateButton(
            type: 'QUICK_REPLY',
            text: 'Contact Support',
          ),
        ],
      ),
      const MessageTemplate(
        id: 102,
        name: 'payment_receipt',
        category: 'UTILITY',
        language: 'en',
        status: 'approved',
        body: 'Payment received for invoice #991.',
      ),
    ];

    for (final brightness in [Brightness.light, Brightness.dark]) {
      testWidgets(
          'renders picker, selects template, fills variables & pops payload in ${brightness.name} theme',
          (tester) async {
        SelectedTemplateSendPayload? poppedResult;
        final fakeRepo = _FakeTemplatesRepository(approvedTemplates);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              templatesRepositoryProvider.overrideWithValue(fakeRepo),
            ],
            child: MaterialApp(
              theme: ThemeData(brightness: brightness, useMaterial3: true),
              home: Scaffold(
                body: Builder(
                  builder: (context) => Center(
                    child: ElevatedButton(
                      onPressed: () async {
                        poppedResult = await showModalBottomSheet<
                            SelectedTemplateSendPayload>(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) => const ChatTemplateSendSheet(),
                        );
                      },
                      child: const Text('Open Templates'),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Templates'));
        await tester.pumpAndSettle();

        expect(find.text('WhatsApp Templates'), findsOneWidget);
        expect(find.text('welcome_offer'), findsOneWidget);

        // Sheet body must paint an opaque themed surface even with transparent modal background
        final sheetMaterial = tester.widget<Material>(
          find
              .descendant(
                of: find.byType(AppDraggableSheet),
                matching: find.byType(Material),
              )
              .first,
        );
        expect(
          sheetMaterial.color,
          brightness == Brightness.dark ? AppColors.gray900 : Colors.white,
        );

        // Filter by Utility category pill
        await tester.tap(find.text('Utility'));
        await tester.pump();
        expect(find.text('payment_receipt'), findsOneWidget);
        expect(find.text('welcome_offer'), findsNothing);

        // Back to All and select welcome_offer
        await tester.tap(find.text('All'));
        await tester.pump();
        await tester.tap(find.text('welcome_offer'));
        await tester.pumpAndSettle();

        expect(find.text('Send Template Message'), findsOneWidget);
        expect(
          tester.widget<AppButton>(find.byType(AppButton)).fullWidth,
          isTrue,
        );
        expect(find.text('Shop Now'), findsOneWidget);
        expect(find.text('Contact Support'), findsOneWidget);

        // Scroll to Personalize Variables section and fill {{1}} & {{2}}
        final sheetScrollable = find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first;
        await tester.scrollUntilVisible(
          find.text('Personalize Variables'),
          180,
          scrollable: sheetScrollable,
        );
        expect(find.text('Personalize Variables'), findsOneWidget);

        final fields = find.byType(TextField);
        await tester.enterText(fields.at(0), 'Asha');
        await tester.enterText(fields.at(1), '25%');
        await tester.pump();

        // Scroll back to preview bubble and verify live variable interpolation
        await tester.scrollUntilVisible(
          find.text('Hello Asha, enjoy 25% off your first order.'),
          -180,
          scrollable: sheetScrollable,
        );
        expect(
          find.text('Hello Asha, enjoy 25% off your first order.'),
          findsOneWidget,
        );

        await tester.tap(find.text('Send Template Message'));
        await tester.pumpAndSettle();

        expect(poppedResult, isNotNull);
        expect(poppedResult!.templateId, '101');
        expect(poppedResult!.templateName, 'welcome_offer');
        expect(poppedResult!.bodyValues, ['Asha', '25%']);
      });
    }
  });
}
