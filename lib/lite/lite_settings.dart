import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/lite/lite_diagnostics.dart';
import 'package:skyward/lite/lite_logs.dart';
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

  Future<void> _openDiagnostics(BuildContext context) async {
    final destination = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: LitePanel(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8, bottom: 8),
                  child: Text(
                    liteCopy(context, 'Diagnostics & logs', '诊断与日志'),
                    style: TextStyle(
                      color: LitePalette.of(context).text,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Material(
                  color: Colors.transparent,
                  child: ListTile(
                    leading: const Icon(Icons.fact_check_outlined),
                    title: Text(liteCopy(context, 'Diagnostics', '诊断')),
                    onTap: () => Navigator.of(sheetContext).pop(0),
                  ),
                ),
                Material(
                  color: Colors.transparent,
                  child: ListTile(
                    leading: const Icon(Icons.article_outlined),
                    title: Text(liteCopy(context, 'Connection logs', '连接日志')),
                    onTap: () => Navigator.of(sheetContext).pop(1),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (!context.mounted || destination == null) return;
    await BaseNavigator.push<void>(
      context,
      destination == 0 ? const LiteDiagnosticsView() : const LiteLogsView(),
    );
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
            eyebrow: 'PREFERENCES  /  LITE',
            title: liteCopy(context, 'Settings', '设置'),
            subtitle: liteCopy(
              context,
              'A smaller control surface for your proxy experience.',
              '为代理体验保留最常用的控制项。',
            ),
          ),
          _SettingsCard(
            title: liteCopy(context, 'Proxy connection', '代理连接'),
            child: _SettingRow(
              icon: Icons.language_rounded,
              title: liteCopy(context, 'Network', '网络'),
              subtitle: liteCopy(
                context,
                'View and configure network options',
                '查看与配置网络选项',
              ),
              onTap: () => _openNetwork(context),
            ),
          ),
          const SizedBox(height: 14),
          _SettingsCard(
            title: liteCopy(context, 'Optional features', '可选功能'),
            child: _SettingRow(
              icon: Icons.block_rounded,
              title: liteCopy(context, 'Ad filtering', '广告过滤'),
              subtitle: liteCopy(
                context,
                'Enable on demand, turn off any time',
                '按需开启，可随时关闭',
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
          ),
          const SizedBox(height: 14),
          _SettingsCard(
            title: liteCopy(context, 'Maintenance', '维护'),
            child: Column(
              children: [
                _SettingRow(
                  icon: Icons.tune_rounded,
                  title: liteCopy(context, 'Preferences', '偏好设置'),
                  onTap: () => _openPreferences(context),
                ),
                Divider(height: 1, color: palette.border),
                _SettingRow(
                  icon: Icons.fact_check_outlined,
                  title: liteCopy(context, 'Diagnostics & logs', '诊断与日志'),
                  onTap: () => unawaited(_openDiagnostics(context)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: Column(
              children: [
                Image.asset(
                  'assets/images/icon.png',
                  width: 34,
                  height: 34,
                  filterQuality: FilterQuality.high,
                ),
                const SizedBox(height: 8),
                Text(
                  'Skyward Lite',
                  style: TextStyle(
                    color: palette.muted,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: .2,
                  ),
                ),
              ],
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
