import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/views/dashboard/lite.dart';
import 'package:skyward/views/navigation.dart';
import 'package:skyward/views/proxies/proxies.dart';
import 'package:skyward/views/tools.dart';

void main() {
  testWidgets(
    'Android Lite navigation keeps only its three core destinations',
    (tester) async {
      final items = Navigation().getItems(androidLite: true, hasProxies: false);

      expect(items.map((item) => item.label), [
        PageLabel.dashboard,
        PageLabel.proxies,
        PageLabel.mine,
      ]);
      expect(items, hasLength(3));
      for (final item in items) {
        expect(item.modes, contains(NavigationItemMode.mobile));
        expect(item.modes, contains(NavigationItemMode.desktop));
      }

      late BuildContext buildContext;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              buildContext = context;
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      final pages = [for (final item in items) item.builder(buildContext)];
      expect(pages[0], isA<LiteDashboardView>());
      expect(pages[1], isA<ProxiesView>());
      expect(pages[2], isA<ToolsView>());
      expect((pages[2] as ToolsView).liteAndroid, isTrue);
    },
  );
}
