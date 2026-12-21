import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/shared/widgets/app_select_sheet.dart';

void main() {
  testWidgets('showAppSelectSheet filters options and returns selected value',
      (tester) async {
    String? result;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                result = await showAppSelectSheet<String>(
                  context,
                  title: 'Filter by source',
                  selectedValue: 'whatsapp',
                  options: const [
                    AppSelectOption(value: 'whatsapp', label: 'WhatsApp'),
                    AppSelectOption(value: 'website', label: 'Website form'),
                    AppSelectOption(value: 'facebook', label: 'Facebook ads'),
                    AppSelectOption(value: 'instagram', label: 'Instagram'),
                    AppSelectOption(value: 'referral', label: 'Referral'),
                    AppSelectOption(value: 'campaign', label: 'Campaign'),
                    AppSelectOption(value: 'manual', label: 'Manual'),
                  ],
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Filter by source'), findsOneWidget);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'insta');
    await tester.pumpAndSettle();
    expect(find.text('Instagram'), findsOneWidget);
    expect(find.text('WhatsApp'), findsNothing);

    await tester.tap(find.text('Instagram'));
    await tester.pumpAndSettle();
    expect(result, 'instagram');
  });
}

