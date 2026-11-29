import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skyward/lite/lite_access.dart';
import 'package:skyward/lite/lite_network_settings.dart';
import 'package:skyward/lite/lite_preferences.dart';
import 'package:skyward/lite/lite_settings.dart';

import '../helpers/test_app.dart';

void main() {
  testWidgets('Lite settings keep proxy essentials and omit diagnostics/logs', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(430, 932)
      ..devicePixelRatio = 1;
    await tester.pumpWidget(
      TestApp(
        locale: const Locale('en'),
        wrapInProviderScope: true,
        homeBuilder: (child) => Scaffold(body: child),
        child: const LiteSettingsView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Network settings'), findsOneWidget);
    expect(find.text('Ad filtering'), findsOneWidget);
    expect(find.text('Preferences'), findsOneWidget);
    expect(find.text('Diagnostics & logs'), findsNothing);
    expect(find.text('Diagnostics'), findsNothing);
    expect(find.text('Connection logs'), findsNothing);

    await tester.tap(find.text('Network settings'));
    await tester.pumpAndSettle();
    expect(find.byType(LiteNetworkSettingsView), findsOneWidget);
    expect(find.text('VPN service'), findsOneWidget);

    await tester.ensureVisible(find.text('Per app'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Per app'));
    await tester.pumpAndSettle();
    expect(find.byType(LitePerAppView), findsOneWidget);
    await tester.tap(find.byTooltip('Back').first);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Back').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Preferences'));
    await tester.pumpAndSettle();
    expect(find.byType(LitePreferencesView), findsOneWidget);
    expect(
      find.text('Choose a language; appearance follows your system.'),
      findsOneWidget,
    );
    expect(find.text('Light · System'), findsOneWidget);
    expect(find.text('Language'), findsNWidgets(2));
    expect(find.text('Liquid glass'), findsNothing);
    expect(find.text('Theme'), findsNothing);
    expect(find.text('Color style'), findsNothing);
    expect(find.text('Font family'), findsNothing);
    expect(find.text('Text size'), findsNothing);
    expect(find.text('Navigation bar style'), findsNothing);

    tester.view
      ..resetPhysicalSize()
      ..resetDevicePixelRatio();
  });
}
