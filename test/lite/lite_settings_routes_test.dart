import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skyward/lite/lite_access.dart';
import 'package:skyward/lite/lite_diagnostics.dart';
import 'package:skyward/lite/lite_logs.dart';
import 'package:skyward/lite/lite_network_settings.dart';
import 'package:skyward/lite/lite_preferences.dart';
import 'package:skyward/lite/lite_settings.dart';

import '../helpers/test_app.dart';

void main() {
  testWidgets('Lite settings routes stay on Lite-designed pages', (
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

    await tester.tap(find.text('Network').last);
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
    await tester.tap(find.text('Preferences').last);
    await tester.pumpAndSettle();
    expect(find.byType(LitePreferencesView), findsOneWidget);
    expect(find.text('Tune the look and feel of Lite.'), findsOneWidget);

    await tester.tap(find.byTooltip('Back').first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Diagnostics & logs'));
    await tester.tap(find.text('Diagnostics & logs'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Diagnostics').last);
    await tester.pumpAndSettle();
    expect(find.byType(LiteDiagnosticsView), findsOneWidget);
    expect(find.text('Core status'), findsNWidgets(2));

    await tester.tap(find.byTooltip('Back').first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Diagnostics & logs'));
    await tester.tap(find.text('Diagnostics & logs'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Connection logs'));
    await tester.pumpAndSettle();
    expect(find.byType(LiteLogsView), findsOneWidget);
    expect(find.text('Waiting for core logs'), findsOneWidget);

    tester.view
      ..resetPhysicalSize()
      ..resetDevicePixelRatio();
  });
}
