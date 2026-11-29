import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/lite/lite_access.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/ui/list.dart';
import 'package:skyward/views/config/network.dart';

class LiteNetworkSettingsView extends ConsumerWidget {
  const LiteNetworkSettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = context.appLocalizations;
    final palette = LitePalette.of(context);
    final vpnEnabled = ref.watch(
      vpnSettingProvider.select((state) => state.enable),
    );
    final isMipsStack = ref.watch(
      patchClashConfigProvider.select(
        (state) => state.tun.stack == TunStack.mips,
      ),
    );
    final authenticationEnabled = ref.watch(
      networkSettingProvider.select((state) => state.authentication.enable),
    );

    return LiteSubpageScaffold(
      title: liteCopy(context, 'Network', '网络'),
      subtitle: liteCopy(
        context,
        'VPN, routes and leak protection',
        'VPN、路由与泄漏防护',
      ),
      icon: Icons.language_rounded,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 2, 10, 3),
            child: LitePanel(
              padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
              radius: 22,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          liteCopy(
                            context,
                            'Android VPN service',
                            'Android VPN 服务',
                          ),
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
                            'The system tunnel and proxy rules are configured below.',
                            '系统隧道与代理规则可在下方配置。',
                          ),
                          style: TextStyle(
                            color: palette.muted,
                            fontSize: 11,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  LiteStatusPill(
                    label: vpnEnabled
                        ? localizations.enabled
                        : localizations.disabled,
                    color: vpnEnabled ? palette.good : palette.muted,
                    icon: vpnEnabled
                        ? Icons.shield_rounded
                        : Icons.shield_outlined,
                  ),
                ],
              ),
            ),
          ),
          LiteGlassSection(
            title: liteCopy(context, 'VPN service', 'VPN 服务'),
            subtitle: liteCopy(
              context,
              'Turn the Android tunnel on or off.',
              '开启或关闭 Android 代理隧道。',
            ),
            footer: localizations.vpnEnableDesc,
            child: generateGroup(const [VPNItem()]),
          ),
          LiteGlassSection(
            title: localizations.vpnBehavior,
            subtitle: liteCopy(
              context,
              'Choose which traffic and apps use the tunnel.',
              '设置哪些流量和应用经过隧道。',
            ),
            child: generateGroup(const [
              TakeoverScopeItem(),
              LocalNetworkItem(),
              AllowBypassItem(),
              LitePerAppItem(),
            ]),
          ),
          LiteGlassSection(
            title: liteCopy(context, 'Proxy behavior', '代理行为'),
            subtitle: liteCopy(
              context,
              'System proxy, bypass domains and DNS protection.',
              '系统代理、绕过域名与 DNS 防护。',
            ),
            footer: [
              if (authenticationEnabled)
                localizations.authenticationSystemProxyDesc,
              localizations.bypassDomainDesc,
              localizations.ipv6InboundDesc,
            ].join('\n'),
            child: generateGroup(const [
              VpnSystemProxyItem(),
              BypassDomainItem(),
              Ipv6Item(),
              DNSHijackingItem(),
            ]),
          ),
          LiteGlassSection(
            title: liteCopy(context, 'Tunnel options', '隧道选项'),
            subtitle: liteCopy(
              context,
              'The stack mode is applied by the core to the Android tunnel.',
              '核心会按所选栈模式配置 Android 隧道。',
            ),
            child: generateGroup(const [TunStackItem()]),
          ),
          LiteGlassSection(
            title: localizations.tun,
            subtitle: liteCopy(
              context,
              'MTU and route inclusion or exclusion.',
              '配置 MTU、包含路由与排除路由。',
            ),
            footer: localizations.tunRouteDesc,
            child: generateGroup(tunItems(isMipsStack: isMipsStack)),
          ),
          LiteGlassSection(
            title: localizations.webrtcGuard,
            subtitle: liteCopy(
              context,
              'Select how WebRTC discovery traffic is handled.',
              '选择 WebRTC 探测流量的处理方式。',
            ),
            footer: localizations.webrtcGuardDesc,
            child: generateGroup(const [WebrtcGuardItem()]),
          ),
        ],
      ),
    );
  }
}
