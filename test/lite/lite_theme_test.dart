import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/lite/lite_flavor.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/providers/providers.dart';

void main() {
  test('Lite brightness follows the system regardless of saved theme mode', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    container
        .read(themeSettingProvider.notifier)
        .update((state) => state.copyWith(themeMode: ThemeMode.light));
    container.read(systemBrightnessProvider.notifier).value = Brightness.dark;
    expect(container.read(currentBrightnessProvider), Brightness.dark);

    container
        .read(themeSettingProvider.notifier)
        .update((state) => state.copyWith(themeMode: ThemeMode.dark));
    container.read(systemBrightnessProvider.notifier).value = Brightness.light;
    expect(container.read(currentBrightnessProvider), Brightness.light);
  }, skip: !isSkywardLiteBuild);

  test('Lite keeps one brand color and ignores legacy color overrides', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final initial = container.read(genColorSchemeProvider(Brightness.light));
    container
        .read(themeSettingProvider.notifier)
        .update(
          (state) => state.copyWith(primaryColor: 0xFF145CFF, pureBlack: true),
        );
    final withLegacyOverrides = container.read(
      genColorSchemeProvider(Brightness.light, color: Colors.blue),
    );

    expect(withLegacyOverrides.primary, initial.primary);
    expect(withLegacyOverrides.surface, initial.surface);
  }, skip: !isSkywardLiteBuild);

  testWidgets('Lite glass stays neutral in light and dark system themes', (
    tester,
  ) async {
    late LitePalette palette;

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(brightness: Brightness.light),
        home: Builder(
          builder: (context) {
            palette = LitePalette.of(context);
            return const Scaffold(body: LitePanel(child: Text('Glass')));
          },
        ),
      ),
    );
    _expectNeutralPalette(palette);
    _expectNoPanelGradients(tester);

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(brightness: Brightness.dark),
        home: Builder(
          builder: (context) {
            palette = LitePalette.of(context);
            return const Scaffold(body: LitePanel(child: Text('Glass')));
          },
        ),
      ),
    );
    _expectNeutralPalette(palette);
    _expectNoPanelGradients(tester);
  }, skip: !isSkywardLiteBuild);
}

void _expectNeutralPalette(LitePalette palette) {
  for (final color in [
    palette.page,
    palette.surface,
    palette.surfaceRaised,
    palette.text,
    palette.muted,
    palette.border,
    palette.accentSoft,
    palette.dock,
  ]) {
    expect(color.red, color.green);
    expect(color.green, color.blue);
  }
  expect(palette.accent, const Color(0xFFF04B28));
  expect(palette.accentInk, palette.accent);
}

void _expectNoPanelGradients(WidgetTester tester) {
  final panels = tester.widgetList<DecoratedBox>(
    find.descendant(
      of: find.byType(LitePanel),
      matching: find.byType(DecoratedBox),
    ),
  );
  expect(panels, isNotEmpty);
  for (final panel in panels) {
    if (panel.decoration case final ShapeDecoration decoration) {
      expect(decoration.gradient, isNull);
    }
  }
}
