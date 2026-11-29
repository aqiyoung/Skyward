import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/providers/providers.dart';

import 'lite_style.dart';

class LiteSettingsView extends ConsumerWidget {
  const LiteSettingsView({super.key});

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
              'Only the options that affect proxy use are kept here.',
              '这里只保留与代理体验直接相关的选项。',
            ),
          ),
          LiteSectionTitle(
            title: liteCopy(context, 'Optional features', '可选功能'),
          ),
          LitePanel(
            padding: const EdgeInsets.fromLTRB(17, 16, 13, 16),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: palette.accentSoft,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    Icons.shield_moon_rounded,
                    color: palette.text,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        liteCopy(context, 'Ad filtering', '广告过滤'),
                        style: TextStyle(
                          color: palette.text,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        liteCopy(
                          context,
                          'Adds built-in block rules when enabled; switch it off any time.',
                          '启用时将内置规则加入当前配置；可随时关闭。',
                        ),
                        style: TextStyle(
                          color: palette.muted,
                          fontSize: 11,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 7),
                Switch.adaptive(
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
              ],
            ),
          ),
          const SizedBox(height: 21),
          LiteSectionTitle(
            title: liteCopy(context, 'Stability first', '稳定优先'),
          ),
          LitePanel(
            padding: const EdgeInsets.all(17),
            child: Column(
              children: [
                _InfoRow(
                  icon: Icons.hub_outlined,
                  title: liteCopy(context, 'Strategy groups', '策略组'),
                  subtitle: liteCopy(
                    context,
                    'Change routes using the existing core actions.',
                    '选路直接调用现有代理核心。',
                  ),
                ),
                Divider(height: 22, color: palette.border),
                _InfoRow(
                  icon: Icons.vpn_lock_outlined,
                  title: liteCopy(context, 'Connection lifecycle', '连接生命周期'),
                  subtitle: liteCopy(
                    context,
                    'The shared VPN/core manager remains responsible for start, stop and recovery.',
                    '启动、停止与恢复仍由共享 VPN/核心管理层负责。',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 17),
          LitePanel(
            padding: const EdgeInsets.all(15),
            color: palette.surfaceRaised,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline_rounded, size: 17, color: palette.muted),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    liteCopy(
                      context,
                      'Lite hides unrelated controls; it does not replace or duplicate the proxy engine.',
                      'Lite 只精简界面，不替换或复制代理内核。',
                    ),
                    style: TextStyle(
                      color: palette.muted,
                      fontSize: 11,
                      height: 1.4,
                    ),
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 19, color: palette.accent),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: palette.text,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: palette.muted,
                  fontSize: 11,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
