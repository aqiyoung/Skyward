import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/l10n/l10n.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/ui/color.dart';
import 'package:skyward/ui/context.dart';
import 'package:skyward/ui/list.dart';
import 'package:skyward/views/theme.dart';

class LitePreferencesView extends ConsumerWidget {
  const LitePreferencesView({super.key});

  Future<void> _resetColors(BuildContext context, WidgetRef ref) async {
    final localizations = context.appLocalizations;
    final confirmed = await dialogs.showMessage(
      message: TextSpan(text: localizations.resetTip),
      destructive: true,
      confirmText: localizations.reset,
    );
    if (confirmed != true || !context.mounted) return;
    ref
        .read(themeSettingProvider.notifier)
        .update(
          (state) => state.copyWith(
            primaryColors: defaultPrimaryColors,
            primaryColor: defaultPrimaryColor,
            colorStyle: ColorStyle.vivid,
          ),
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.appLocalizations;
    final theme = ref.watch(themeSettingProvider);
    final locale = ref.watch(
      appSettingProvider.select((state) => state.locale),
    );
    final selectedLocale = getLocaleForString(locale);
    final themeMode = ref.watch(
      themeSettingProvider.select((state) => state.themeMode),
    );
    final liquidGlass = ref.watch(
      themeSettingProvider.select((state) => state.liquidGlass),
    );
    final pureBlack = ref.watch(
      themeSettingProvider.select((state) => state.pureBlack),
    );
    final isDark = ref.watch(currentBrightnessProvider) == Brightness.dark;
    final navigationStyle = ref.watch(
      appSettingProvider.select((state) => state.navigationBarStyle),
    );
    final tabAnimation = ref.watch(
      appSettingProvider.select((state) => state.tabAnimation),
    );
    final hapticFeedback = ref.watch(
      appSettingProvider.select((state) => state.hapticFeedback),
    );
    final hideDockLabel = ref.watch(
      themeSettingProvider.select((state) => state.dockHideLabelOnScroll),
    );

    return LiteSubpageScaffold(
      title: liteCopy(context, 'Preferences', '偏好设置'),
      subtitle: liteCopy(
        context,
        'Tune the look and feel of Lite.',
        '调整 Lite 的外观与交互。',
      ),
      icon: Icons.tune_rounded,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 26),
        children: [
          LiteGlassSection(
            title: liteCopy(context, 'Appearance', '外观'),
            subtitle: liteCopy(
              context,
              'Language, theme and the amount of glass blur.',
              '语言、主题与玻璃模糊效果。',
            ),
            child: generateGroup([
              ListItem<LiquidGlassMode>.options(
                title: Text(l.liquidGlass),
                options: LiquidGlassMode.values,
                value: liquidGlass,
                textBuilder: (mode) => switch (mode) {
                  LiquidGlassMode.none => l.none,
                  LiquidGlassMode.standard => l.standard,
                  LiquidGlassMode.ultra => l.ultra,
                },
                onChanged: (value) => ref
                    .read(themeSettingProvider.notifier)
                    .update((state) => state.copyWith(liquidGlass: value)),
              ),
              ListItem<Locale?>.options(
                title: Text(l.language),
                options: [null, ...AppLocalizations.delegate.supportedLocales],
                value: selectedLocale,
                textBuilder: (value) =>
                    value == null ? l.defaultText : value.label,
                onChanged: (value) => ref
                    .read(appSettingProvider.notifier)
                    .update(
                      (state) => state.copyWith(locale: value?.toString()),
                    ),
              ),
              ListItem<ThemeMode>.options(
                title: Text(l.theme),
                options: ThemeMode.values,
                value: themeMode,
                textBuilder: (mode) => switch (mode) {
                  ThemeMode.system => l.auto,
                  ThemeMode.light => l.light,
                  ThemeMode.dark => l.dark,
                },
                onChanged: (value) => ref
                    .read(themeSettingProvider.notifier)
                    .update((state) => state.copyWith(themeMode: value)),
              ),
              ListItem.toggle(
                title: Text(l.pureBlackMode),
                value: pureBlack,
                onChanged: (value) => ref
                    .read(themeSettingProvider.notifier)
                    .update(
                      (state) => state.copyWith(
                        pureBlack: value,
                        themeMode: value && !isDark
                            ? ThemeMode.dark
                            : state.themeMode,
                      ),
                    ),
              ),
            ]),
          ),
          LiteGlassSection(
            title: l.colorsSection,
            subtitle: liteCopy(
              context,
              'Choose an accent and color treatment.',
              '选择强调色与色彩风格。',
            ),
            trailing: themeColorsAreDefault(theme)
                ? null
                : IconButton(
                    tooltip: l.reset,
                    onPressed: () => _resetColors(context, ref),
                    icon: const Icon(Icons.restart_alt_rounded),
                    color: LitePalette.of(context).accentInk,
                  ),
            child: Column(
              children: [
                const ThemeColorItem(),
                const SizedBox(height: 8),
                generateGroup(const [ColorStyleItem()]),
              ],
            ),
          ),
          LiteGlassSection(
            title: l.navigationSection,
            subtitle: liteCopy(
              context,
              'Adjust the floating dock shown across the Lite tabs.',
              '调整 Lite 页面底部的浮动 Dock。',
            ),
            child: generateGroup([
              ListItem<NavigationBarStyle>.options(
                title: Text(l.navigationBarStyle),
                options: NavigationBarStyle.values,
                value: navigationStyle,
                textBuilder: (style) => switch (style) {
                  NavigationBarStyle.docked => l.docked,
                  NavigationBarStyle.floating => l.floating,
                  NavigationBarStyle.capsule => l.capsule,
                },
                onChanged: (value) => ref
                    .read(appSettingProvider.notifier)
                    .update(
                      (state) => state.copyWith(navigationBarStyle: value),
                    ),
              ),
              const _DockScaleRow(),
              ListItem.toggle(
                title: Text(l.hideLabelOnScroll),
                subtitle: Text(l.hideLabelOnScrollDesc),
                value: hideDockLabel,
                onChanged: (value) => ref
                    .read(themeSettingProvider.notifier)
                    .update(
                      (state) => state.copyWith(dockHideLabelOnScroll: value),
                    ),
              ),
            ]),
          ),
          LiteGlassSection(
            title: l.motionSection,
            subtitle: liteCopy(
              context,
              'Choose tab transitions and haptic feedback.',
              '设置标签切换动画与触觉反馈。',
            ),
            child: generateGroup([
              ListItem<TabAnimation>.options(
                title: Text(l.tabAnimation),
                options: TabAnimation.values,
                value: tabAnimation,
                textBuilder: (animation) => switch (animation) {
                  TabAnimation.slide => l.slide,
                  TabAnimation.fade => l.fade,
                },
                onChanged: (value) => ref
                    .read(appSettingProvider.notifier)
                    .update((state) => state.copyWith(tabAnimation: value)),
              ),
              ListItem.toggle(
                title: Text(l.hapticFeedback),
                subtitle: Text(l.hapticFeedbackDesc),
                value: hapticFeedback,
                onChanged: (value) => ref
                    .read(appSettingProvider.notifier)
                    .update((state) => state.copyWith(hapticFeedback: value)),
              ),
            ]),
          ),
          LiteGlassSection(
            title: l.textSection,
            subtitle: liteCopy(
              context,
              'Choose your font and reading scale.',
              '选择字体与阅读字号。',
            ),
            child: const Column(
              children: [FontFamilyRow(), SizedBox(height: 8), TextScaleCard()],
            ),
          ),
        ],
      ),
    );
  }
}

class _DockScaleRow extends ConsumerStatefulWidget {
  const _DockScaleRow();

  @override
  ConsumerState<_DockScaleRow> createState() => _DockScaleRowState();
}

class _DockScaleRowState extends ConsumerState<_DockScaleRow> {
  double? _draft;

  void _commit(double value) {
    setState(() => _draft = null);
    ref
        .read(themeSettingProvider.notifier)
        .update((state) => state.copyWith(dockScale: value));
  }

  @override
  Widget build(BuildContext context) {
    final scale = ref.watch(
      themeSettingProvider.select((state) => state.dockScale),
    );
    final value = _draft ?? scale;
    final percent = '${(value * 100).round()}%';
    return ListItem(
      title: Text(context.appLocalizations.dockScale),
      padding: const EdgeInsets.only(left: 16, right: 8),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(percent, style: context.listSubtitleStyle),
          const SizedBox(width: 8),
          SizedBox(
            width: 122,
            child: Slider(
              min: .8,
              max: 1.2,
              divisions: 8,
              value: value,
              onChanged: (next) => setState(() => _draft = next),
              onChangeEnd: _commit,
            ),
          ),
        ],
      ),
    );
  }
}
