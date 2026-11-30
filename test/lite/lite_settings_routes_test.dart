import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/database/database.dart';
import 'package:skyward/lite/lite_access.dart';
import 'package:skyward/lite/lite_ad_filter.dart';
import 'package:skyward/lite/lite_network_settings.dart';
import 'package:skyward/lite/lite_preferences.dart';
import 'package:skyward/lite/lite_settings.dart';

import '../helpers/test_app.dart';

void main() {
  late Database originalDatabase;
  late Database testDatabase;

  setUp(() {
    originalDatabase = database;
    testDatabase = Database(NativeDatabase.memory());
    database = testDatabase;
  });

  tearDown(() async {
    await testDatabase.close();
    database = originalDatabase;
  });

  testWidgets('Lite settings keep essentials and hide advanced TUN controls', (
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
    expect(find.byType(Switch), findsNothing);
    expect(find.text('Preferences'), findsOneWidget);
    expect(find.text('Diagnostics & logs'), findsNothing);
    expect(find.text('Diagnostics'), findsNothing);
    expect(find.text('Connection logs'), findsNothing);

    await tester.tap(find.text('Ad filtering'));
    await tester.pumpAndSettle();
    expect(find.byType(LiteAdFilteringView), findsOneWidget);
    expect(find.text('Blocked connections'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.byType(Switch), findsOneWidget);
    await tester.tap(find.byTooltip('Back').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Network settings'));
    await tester.pumpAndSettle();
    expect(find.byType(LiteNetworkSettingsView), findsOneWidget);
    expect(find.text('VPN service'), findsOneWidget);
    expect(find.text('Advanced tunnel options'), findsNothing);
    expect(find.text('Tunnel options'), findsNothing);
    expect(find.text('Stack mode'), findsNothing);
    expect(find.text('MTU'), findsNothing);

    await tester.ensureVisible(find.text('Per app'));
    await tester.pumpAndSettle();
    expect(find.text('LAN proxy'), findsNothing);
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
