import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/common/common.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/l10n/l10n.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/ui/list.dart';

class LitePreferencesView extends ConsumerWidget {
  const LitePreferencesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.appLocalizations;
    final locale = ref.watch(
      appSettingProvider.select((state) => state.locale),
    );
    final selectedLocale = getLocaleForString(locale);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final palette = LitePalette.of(context);

    return LiteSubpageScaffold(
      title: liteCopy(context, 'Preferences', '偏好设置'),
      subtitle: liteCopy(
        context,
        'Choose a language; appearance follows your system.',
        '选择界面语言，外观自动跟随系统。',
      ),
      icon: Icons.tune_rounded,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 26),
        children: [
          LiteGlassSection(
            title: liteCopy(context, 'Appearance', '外观'),
            subtitle: liteCopy(
              context,
              'One Skyward palette; light and dark follow your device.',
              '统一 Skyward 品牌配色，浅色与深色跟随系统。',
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: palette.accentSoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.brightness_auto_rounded,
                      color: palette.accent,
                      size: 23,
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          liteCopy(context, 'System appearance', '系统外观'),
                          style: TextStyle(
                            color: palette.text,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          liteCopy(
                            context,
                            'The interface changes with your device.',
                            '界面明暗随设备设置自动切换。',
                          ),
                          style: TextStyle(color: palette.muted, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  LiteStatusPill(
                    label: isDark
                        ? liteCopy(context, 'Dark · System', '深色 · 系统')
                        : liteCopy(context, 'Light · System', '浅色 · 系统'),
                    color: isDark ? palette.accent : palette.good,
                    icon: isDark
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                  ),
                ],
              ),
            ),
          ),
          LiteGlassSection(
            title: liteCopy(context, 'Language', '语言'),
            subtitle: liteCopy(
              context,
              'Choose the app language.',
              '选择应用显示语言。',
            ),
            child: generateGroup([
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
            ]),
          ),
        ],
      ),
    );
  }
}
