import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/lite/lite_flavor.dart';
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
}
