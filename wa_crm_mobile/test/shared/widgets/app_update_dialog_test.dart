import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/services/app_version_service.dart';
import 'package:wa_crm_mobile/shared/widgets/app_update_dialog.dart';

void main() {
  testWidgets('AppUpdateDialog shows Later button for optional update',
      (tester) async {
    const info = AppUpdateInfo(
      currentVersion: '1.0.0',
      storeVersion: '1.1.0',
      releaseNotes: 'Bug fixes and speed improvements.',
      isForceUpdate: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppUpdateDialog(
            info: info,
            onUpdatePressed: () {},
          ),
        ),
      ),
    );

    expect(find.text('New Update Available'), findsOneWidget);
    expect(find.text('v1.0.0'), findsOneWidget);
    expect(find.text('v1.1.0'), findsOneWidget);
    expect(find.text('Update Now'), findsOneWidget);
    expect(find.text('Later'), findsOneWidget);
  });

  testWidgets('AppUpdateDialog hides Later button for force update',
      (tester) async {
    const info = AppUpdateInfo(
      currentVersion: '1.0.0',
      storeVersion: '2.0.0',
      isForceUpdate: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppUpdateDialog(
            info: info,
            onUpdatePressed: () {},
          ),
        ),
      ),
    );

    expect(find.text('Update Required'), findsOneWidget);
    expect(find.text('Update Now'), findsOneWidget);
    expect(find.text('Later'), findsNothing);
  });
}
