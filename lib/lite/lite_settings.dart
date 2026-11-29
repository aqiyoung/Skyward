import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/lite/lite_network_settings.dart';
import 'package:skyward/lite/lite_preferences.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/ui/navigator.dart';

import 'lite_style.dart';

class LiteSettingsView extends ConsumerWidget {
  const LiteSettingsView({super.key});

  void _openNetwork(BuildContext context) {
    unawaited(
      BaseNavigator.push<void>(context, const LiteNetworkSettingsView()),
    );
  }

  void _openPreferences(BuildContext context) {
    unawaited(BaseNavigator.push<void>(context, const LitePreferencesView()));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = LitePalette.of(context);
    final adBlock = ref.watch(
      appSettingProvider.select((state) => state.adBlock),
    );

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 122),
        children: [
          LitePageHeading(
            eyebrow: 'PROXY CONTROL  /  LITE',
            title: liteCopy(context, 'Settings', '设置'),
            subtitle: liteCopy(
              context,
              'Only the controls needed for a stable proxy connection.',
              '只保留稳定代理所需的设置。',
            ),
          ),
          _SettingsCard(
            title: liteCopy(context, 'Proxy connection', '代理连接'),
            child: Column(
              children: [
                _SettingRow(
                  icon: Icons.language_rounded,
                  title: liteCopy(context, 'Network settings', '网络设置'),
                  subtitle: liteCopy(
                    context,
                    'VPN, routes and traffic handling',
                    'VPN、路由与流量处理',
                  ),
                  onTap: () => _openNetwork(context),
                ),
                Divider(height: 1, color: palette.border),
                _SettingRow(
                  icon: Icons.block_rounded,
                  title: liteCopy(context, 'Ad filtering', '广告过滤'),
                  subtitle: liteCopy(
                    context,
                    'Optional; turn it on or off any time',
                    '可选功能，可随时开启或关闭',
                  ),
                  trailing: Switch.adaptive(
                    value: adBlock,
                    activeColor: palette.accent,
                    onChanged: (value) {
                      ref
                          .read(appSettingProvider.notifier)
                          .update((state) => state.copyWith(adBlock: value));
                      unawaited(
                        ref
                            .read(setupActionProvider.notifier)
                            .applyProfile(force: true),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _SettingsCard(
            title: liteCopy(context, 'Interface', '界面'),
            child: _SettingRow(
              icon: Icons.tune_rounded,
              title: liteCopy(context, 'Preferences', '偏好设置'),
              subtitle: liteCopy(
                context,
                'Language and system appearance',
                '语言与跟随系统的外观',
              ),
              onTap: () => _openPreferences(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return LitePanel(
      padding: const EdgeInsets.fromLTRB(17, 16, 12, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 11),
            child: Text(
              title,
              style: TextStyle(
                color: palette.text,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Divider(height: 1, color: palette.border),
          child,
        ],
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          Icon(icon, size: 24, color: palette.text),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: palette.text,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: TextStyle(color: palette.muted, fontSize: 11),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null)
            trailing!
          else if (onTap != null)
            Icon(Icons.chevron_right_rounded, color: palette.muted, size: 25),
        ],
      ),
    );
    if (onTap == null) return row;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: row,
    );
  }
}
