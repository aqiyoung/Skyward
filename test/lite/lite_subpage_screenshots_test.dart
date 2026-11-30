import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show AssetImage, precacheImage;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/lite/lite_network_settings.dart';
import 'package:skyward/lite/lite_preferences.dart';
import 'package:skyward/lite/lite_root.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/lite/lite_subscriptions.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/widgets/icon.dart';

import '../helpers/test_app.dart';
import '../helpers/test_profiles.dart';

const _frameSize = Size(430, 932);
const _captureKey = ValueKey<String>('lite-page-screenshot-capture');
const _pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');

Directory _materialFontDirectory() {
  final roots = <Directory>[
    if (Platform.environment['FLUTTER_ROOT'] case final root?) Directory(root),
    File(Platform.resolvedExecutable).parent,
  ];
  for (final root in roots) {
    var directory = root;
    while (true) {
      final candidate = Directory(
        '${directory.path}/bin/cache/artifacts/material_fonts',
      );
      if (File('${candidate.path}/Roboto-Regular.ttf').existsSync()) {
        return candidate;
      }
      if (directory.parent.path == directory.path) break;
      directory = directory.parent;
    }
  }
  throw StateError('Could not locate Flutter SDK material fonts');
}

Future<ByteData> _fontData(String name) async {
  final bytes = await File(
    '${_materialFontDirectory().path}/$name',
  ).readAsBytes();
  return ByteData.sublistView(bytes);
}

Future<ByteData> _cjkFontData() async {
  const candidates = [
    '/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc',
    '/usr/share/fonts/truetype/noto/NotoSansCJK-Regular.ttc',
  ];
  File? font;
  for (final path in candidates) {
    final candidate = File(path);
    if (candidate.existsSync()) {
      font = candidate;
      break;
    }
  }
  if (font == null) {
    throw StateError('Install fonts-noto-cjk to render zh_CN screenshots');
  }
  return ByteData.sublistView(await font.readAsBytes());
}

Future<void> _loadScreenshotFonts() async {
  final roboto = FontLoader('Roboto')
    ..addFont(_fontData('Roboto-Regular.ttf'))
    ..addFont(_fontData('Roboto-Bold.ttf'));
  await roboto.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(_fontData('MaterialIcons-Regular.otf'));
  await icons.load();
  final cjk = FontLoader('LiteScreenshotCjk')..addFont(_cjkFontData());
  await cjk.load();
}

Future<void> _capture(
  WidgetTester tester,
  String name,
  Widget page, {
  Future<void> Function(WidgetTester tester)? prepare,
  Brightness brightness = Brightness.light,
  List<Override> overrides = const [],
}) async {
  final pluginDirectory = Directory(
    'build/lite-page-screenshots/test-data',
  ).absolute;
  await tester.runAsync(() => pluginDirectory.create(recursive: true));
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    _pathProviderChannel,
    (_) async => pluginDirectory.path,
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      _pathProviderChannel,
      null,
    ),
  );
  stdout.writeln('capture:$name:before-pumpWidget');
  tester.binding.platformDispatcher.platformBrightnessTestValue = brightness;
  tester.view
    ..physicalSize = _frameSize
    ..devicePixelRatio = 1;
  final paletteContainer = ProviderContainer();
  final lightColorScheme = paletteContainer.read(
    genColorSchemeProvider(Brightness.light),
  );
  final darkColorScheme = paletteContainer.read(
    genColorSchemeProvider(Brightness.dark),
  );
  paletteContainer.dispose();
  await tester.pumpWidget(
    TestApp(
      locale: const Locale('zh', 'CN'),
      theme: ThemeData(
        colorScheme: lightColorScheme,
        fontFamily: 'Roboto',
        fontFamilyFallback: const ['LiteScreenshotCjk'],
      ),
      darkTheme: ThemeData(
        colorScheme: darkColorScheme,
        fontFamily: 'Roboto',
        fontFamilyFallback: const ['LiteScreenshotCjk'],
      ),
      themeMode: ThemeMode.system,
      wrapInProviderScope: true,
      overrides: overrides,
      homeBuilder: (child) => Scaffold(
        backgroundColor: Colors.transparent,
        body: RepaintBoundary(
          key: _captureKey,
          child: Stack(
            fit: StackFit.expand,
            children: [const LiteAtmosphere(), child],
          ),
        ),
      ),
      child: page,
    ),
  );
  if (prepare != null) await prepare(tester);
  if (find.byType(CommonTargetIcon).evaluate().isNotEmpty) {
    await _precacheGroupLogos(tester);
  }
  stdout.writeln('capture:$name:after-pumpWidget');
  // Render a deterministic frame without waiting on animated controls.
  await tester.pump(const Duration(milliseconds: 300));
  stdout.writeln('capture:$name:after-pump');

  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(_captureKey),
  );
  final bytes = await tester.runAsync(() async {
    stdout.writeln('capture:$name:before-toImage');
    final image = await boundary.toImage(pixelRatio: 1);
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      stdout.writeln('capture:$name:after-toByteData');
      return data;
    } finally {
      image.dispose();
    }
  });
  if (bytes == null) throw StateError('PNG encoding failed for $name');

  await tester.runAsync(() async {
    final directory = Directory('build/lite-page-screenshots');
    await directory.create(recursive: true);
    await File(
      '${directory.path}/$name.png',
    ).writeAsBytes(bytes.buffer.asUint8List(), flush: true);
  });
  stdout.writeln('capture:$name:after-file-write');

  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(milliseconds: 1));
  stdout.writeln('capture:$name:after-unmount');
  tester.view
    ..resetPhysicalSize()
    ..resetDevicePixelRatio();
  tester.binding.platformDispatcher.clearPlatformBrightnessTestValue();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  if (!const bool.fromEnvironment('SKYWARD_LITE')) {
    test(
      'Lite page screenshots require the Lite flavor',
      () {},
      skip: 'Run with --dart-define=SKYWARD_LITE=true',
    );
    return;
  }
  setUpAll(_loadScreenshotFonts);

  testWidgets('captures Lite dashboard', (tester) async {
    await _capture(
      tester,
      'dashboard',
      const LiteRoot(),
      prepare: (tester) async {
        final dock = find.byKey(const ValueKey<String>('lite-dock'));
        expect(dock, findsOneWidget);
        expect(
          find.descendant(
            of: dock,
            matching: find.byIcon(Icons.shield_rounded),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dock, matching: find.byIcon(Icons.route_rounded)),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dock, matching: find.byIcon(Icons.tune_rounded)),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dock, matching: find.byType(InkWell)),
          findsNWidgets(3),
        );
        expect(
          find.descendant(of: dock, matching: find.byType(AnimatedContainer)),
          findsNothing,
        );
      },
    );
  });

  testWidgets('captures Lite dashboard following dark system appearance', (
    tester,
  ) async {
    await _capture(
      tester,
      'dashboard-dark',
      const LiteRoot(),
      brightness: Brightness.dark,
    );
  });

  testWidgets('captures Lite nodes with strategy groups collapsed by default', (
    tester,
  ) async {
    final groups = _strategyTestGroups();
    await _capture(
      tester,
      'nodes',
      const LiteRoot(),
      overrides: _strategyGroupOverrides(groups),
      prepare: (tester) async {
        await tester.tap(find.text('节点').last);
        await tester.pump();
        expect(find.text('节点与策略组'), findsOneWidget);
        await _expectStrategyGroupsCollapsedAndExpandable(tester);
      },
    );
  });

  testWidgets('captures Lite nodes following dark system appearance', (
    tester,
  ) async {
    final groups = _strategyTestGroups();
    await _capture(
      tester,
      'nodes-dark',
      const LiteRoot(),
      brightness: Brightness.dark,
      overrides: _strategyGroupOverrides(groups),
      prepare: (tester) async {
        await tester.tap(find.text('节点').last);
        await tester.pump();
        expect(find.text('节点与策略组'), findsOneWidget);
        await _expectStrategyGroupsCollapsedAndExpandable(tester);
      },
    );
  });

  testWidgets('captures Lite settings root', (tester) async {
    await _capture(
      tester,
      'settings',
      const LiteRoot(),
      prepare: (tester) async {
        expect(find.text('广告过滤'), findsNothing);
        await tester.tap(find.text('设置').last);
      },
    );
  });

  testWidgets('captures Lite network settings', (tester) async {
    await _capture(tester, 'network', const LiteNetworkSettingsView());
  });

  testWidgets(
    'captures Lite subscriptions collapsed by default and expandable',
    (tester) async {
      final profile = _subscriptionTestProfile();
      await _capture(
        tester,
        'subscriptions',
        const LiteSubscriptionsView(),
        overrides: _subscriptionOverrides(profile),
        prepare: (tester) async => _expectSubscriptionLayout(tester),
      );
    },
  );

  testWidgets('captures Lite subscriptions in dark system appearance', (
    tester,
  ) async {
    final profile = _subscriptionTestProfile();
    await _capture(
      tester,
      'subscriptions-dark',
      const LiteSubscriptionsView(),
      brightness: Brightness.dark,
      overrides: _subscriptionOverrides(profile),
      prepare: (tester) async => _expectSubscriptionLayout(tester),
    );
  });

  testWidgets('captures Lite preferences', (tester) async {
    await _capture(
      tester,
      'preferences',
      const LitePreferencesView(),
      prepare: (tester) async {
        expect(find.text('浅色 · 系统'), findsOneWidget);
      },
    );
  });

  testWidgets('captures Lite preferences following dark system appearance', (
    tester,
  ) async {
    await _capture(
      tester,
      'preferences-dark',
      const LitePreferencesView(),
      brightness: Brightness.dark,
      prepare: (tester) async {
        expect(find.text('深色 · 系统'), findsOneWidget);
      },
    );
  });
}

Profile _subscriptionTestProfile() => const Profile(
  id: 41,
  type: ProfileType.url,
  label: 'gh-proxy.com',
  url: 'https://gh-proxy.com/subscribe',
  autoUpdateDuration: Duration(hours: 6),
  subscriptionInfo: SubscriptionInfo(
    upload: 120000,
    download: 340000,
    total: 1000000,
  ),
);

List<Override> _subscriptionOverrides(Profile profile) => [
  profilesProvider.overrideWith(() => TestProfiles([profile])),
  currentProfileIdProvider.overrideWithBuild((_, _) => profile.id),
];

List<Group> _strategyTestGroups() => const [
  Group(
    name: '节点选择',
    type: GroupType.Selector,
    icon: 'assets/images/groups/rocket.png',
    hidden: false,
    now: '日本节点',
    all: [
      Proxy(name: '日本节点', type: 'ss'),
      Proxy(name: '香港节点', type: 'ss'),
      Proxy(name: '台湾节点', type: 'ss'),
    ],
  ),
  Group(
    name: '自动选择',
    type: GroupType.URLTest,
    icon: 'assets/images/groups/auto.png',
    hidden: false,
    now: '新加坡节点',
    all: [
      Proxy(name: '新加坡节点', type: 'ss'),
      Proxy(name: '首尔节点', type: 'ss'),
    ],
  ),
];

List<Override> _strategyGroupOverrides(List<Group> groups) => [
  currentGroupsStateProvider.overrideWithValue(GroupsState(value: groups)),
  groupsProvider.overrideWithValue(groups),
];

Future<void> _precacheGroupLogos(WidgetTester tester) async {
  final finder = find.byType(CommonTargetIcon);
  final icons = tester.widgetList<CommonTargetIcon>(finder).toList();
  final elements = tester.elementList(finder).toList();
  for (var index = 0; index < icons.length; index++) {
    final src = icons[index].src;
    if (src.startsWith('assets/')) {
      await tester.runAsync(
        () => precacheImage(AssetImage(src), elements[index]),
      );
    }
  }
  await tester.pump();
}

Future<void> _expectStrategyGroupsCollapsedAndExpandable(
  WidgetTester tester,
) async {
  final groupIcons = tester.widgetList<CommonTargetIcon>(
    find.byType(CommonTargetIcon),
  );
  expect(groupIcons.map((icon) => icon.src), [
    'assets/images/groups/rocket.png',
    'assets/images/groups/auto.png',
  ]);
  expect(find.text('节点选择'), findsOneWidget);
  expect(find.text('香港节点'), findsNothing);
  expect(find.text('首尔节点'), findsNothing);

  await tester.tap(find.text('节点选择'));
  await tester.pumpAndSettle();
  expect(find.text('香港节点'), findsOneWidget);
  await tester.tap(find.text('更改'));
  await tester.pumpAndSettle();
  expect(find.text('3 条可用线路'), findsOneWidget);
  await tester.tap(find.byIcon(Icons.close_rounded));
  await tester.pumpAndSettle();

  await tester.tap(find.text('节点选择'));
  await tester.pumpAndSettle();
  expect(find.text('香港节点'), findsNothing);

  await tester.ensureVisible(find.text('自动选择'));
  await tester.tap(find.text('自动选择'));
  await tester.pumpAndSettle();
  expect(find.text('首尔节点'), findsOneWidget);
  await tester.tap(find.text('自动选择'));
  await tester.pumpAndSettle();
  expect(find.text('首尔节点'), findsNothing);
}

Future<void> _expectSubscriptionLayout(WidgetTester tester) async {
  expect(find.text('当前订阅'), findsOneWidget);
  expect(find.text('远程订阅'), findsNothing);
  expect(find.text('449 KB / 977 KB'), findsNothing);
  expect(find.byType(LiteStatusPill), findsNothing);
  expect(find.byType(LitePanel), findsOneWidget);
  expect(find.byType(ExpansionTile), findsOneWidget);

  await tester.tap(find.text('当前订阅'));
  await tester.pumpAndSettle();
  expect(find.text('远程订阅'), findsOneWidget);
  expect(find.text('449 KB / 977 KB'), findsOneWidget);
  await tester.tap(find.text('当前订阅'));
  await tester.pumpAndSettle();
  expect(find.text('远程订阅'), findsNothing);
  expect(find.text('449 KB / 977 KB'), findsNothing);

  final addButton = tester.widget<FilledButton>(find.byType(FilledButton));
  expect(
    addButton.style?.shape?.resolve(const <WidgetState>{}),
    isA<RoundedRectangleBorder>(),
  );
  final updateButton = tester.widget<OutlinedButton>(
    find.byType(OutlinedButton),
  );
  expect(
    updateButton.style?.shape?.resolve(const <WidgetState>{}),
    isA<RoundedRectangleBorder>(),
  );
}
