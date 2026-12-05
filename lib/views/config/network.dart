import 'dart:io';

import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/features/form/form.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/views/access.dart';
import 'package:skyward/views/config/override.dart';
import 'package:skyward/views/config/tun.dart';
import 'package:skyward/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' show dirname, join;

typedef _VpnUpdate<T> = VpnProps Function(VpnProps state, T value);

typedef _NetworkUpdate<T> = NetworkProps Function(NetworkProps state, T value);

typedef _TunUpdate<T> =
    PatchClashConfig Function(PatchClashConfig state, T value);

ConfigWriter<T> _vpnWriter<T>(_VpnUpdate<T> update) {
  return (ref, value) => ref
      .read(vpnSettingProvider.notifier)
      .update((state) => update(state, value));
}

ConfigWriter<T> _networkWriter<T>(_NetworkUpdate<T> update) {
  return (ref, value) => ref
      .read(networkSettingProvider.notifier)
      .update((state) => update(state, value));
}

ConfigWriter<T> _tunWriter<T>(_TunUpdate<T> update) {
  return (ref, value) => ref
      .read(patchClashConfigProvider.notifier)
      .update((state) => update(state, value));
}

ConfigToggleItem _vpnToggle({
  required ConfigLabel title,
  ConfigLabel? subtitle,
  required bool Function(VpnProps state) select,
  required _VpnUpdate<bool> update,
}) {
  return ConfigToggleItem(
    title: title,
    subtitle: subtitle,
    selector: vpnSettingProvider.select(select),
    onChanged: _vpnWriter(update),
  );
}

ConfigToggleItem _networkToggle({
  required ConfigLabel title,
  required bool Function(NetworkProps state) select,
  required _NetworkUpdate<bool> update,
}) {
  return ConfigToggleItem(
    title: title,
    selector: networkSettingProvider.select(select),
    onChanged: _networkWriter(update),
  );
}

class VPNItem extends ConsumerWidget {
  const VPNItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return _vpnToggle(
      title: (l) => 'VPN',
      select: (state) => state.enable,
      update: (state, value) => state.copyWith(enable: value),
    );
  }
}

class TUNItem extends ConsumerWidget {
  const TUNItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return ConfigToggleItem(
      title: (l) => l.tun,
      selector: patchClashConfigProvider.select((state) => state.tun.enable),
      onChanged: _tunWriter(
        (state, value) => state.copyWith.tun(enable: value),
      ),
    );
  }
}

class AllowBypassItem extends ConsumerWidget {
  const AllowBypassItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return _vpnToggle(
      title: (l) => l.allowBypass,
      subtitle: (l) => l.allowBypassDesc,
      select: (state) => state.allowBypass,
      update: (state, value) => state.copyWith(allowBypass: value),
    );
  }
}

class TakeoverScopeItem extends StatelessWidget {
  const TakeoverScopeItem({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return ListItem(
      title: Text(appLocalizations.takeoverScope),
      subtitle: Text(appLocalizations.takeoverScopeDesc),
      trailing: Text(
        appLocalizations.takeoverScopeAlways,
        style: AppTextStyle.footnote
            .of(context)
            .copyWith(color: context.colorScheme.onSurfaceVariant),
      ),
    );
  }
}

class LocalNetworkItem extends ConsumerWidget {
  const LocalNetworkItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return ConfigToggleItem(
      title: (l) => l.localNetwork,
      subtitle: (l) => l.localNetworkDesc,
      selector: networkSettingProvider.select(
        (state) => !state.bypassPrivateRoute,
      ),
      onChanged: (r, value) => r
          .read(networkSettingProvider.notifier)
          .update((state) => state.copyWith(bypassPrivateRoute: !value)),
    );
  }
}

class PerAppItem extends ConsumerWidget {
  const PerAppItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final appLocalizations = context.appLocalizations;
    final accessControl = ref.watch(
      vpnSettingProvider.select((state) => state.accessControlProps),
    );
    return ListItem.open(
      title: Text(appLocalizations.perApp),
      subtitle: Text(
        accessControl.enable
            ? appLocalizations.accessControlSelectedCount(
                accessControl.currentList.length,
              )
            : appLocalizations.perAppDesc,
      ),
      widget: const AccessView(),
    );
  }
}

class VpnSystemProxyItem extends ConsumerWidget {
  const VpnSystemProxyItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return _vpnToggle(
      title: (l) => l.systemProxy,
      subtitle: (l) => 'Route device proxy traffic through Skyward.',
      select: (state) => state.systemProxy,
      update: (state, value) => state.copyWith(systemProxy: value),
    );
  }
}

class SystemProxyItem extends ConsumerWidget {
  const SystemProxyItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return _networkToggle(
      title: (l) => l.systemProxy,
      select: (state) => state.systemProxy,
      update: (state, value) => state.copyWith(systemProxy: value),
    );
  }
}

class Ipv6Item extends ConsumerWidget {
  const Ipv6Item({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return _vpnToggle(
      title: (l) => 'IPv6',
      subtitle: (l) => l.ipv6InboundDesc,
      select: (state) => state.ipv6,
      update: (state, value) => state.copyWith(ipv6: value),
    );
  }
}

class AutoSetSystemDnsItem extends ConsumerWidget {
  const AutoSetSystemDnsItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return _networkToggle(
      title: (l) => l.autoSetSystemDns,
      select: (state) => state.autoSetSystemDns,
      update: (state, value) => state.copyWith(autoSetSystemDns: value),
    );
  }
}

class DNSHijackingItem extends ConsumerWidget {
  const DNSHijackingItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return _vpnToggle(
      title: (l) => l.dnsHijacking,
      subtitle: (l) => 'Redirects DNS requests through the proxy.',
      select: (state) => state.dnsHijacking,
      update: (state, value) => state.copyWith(dnsHijacking: value),
    );
  }
}

class TunStackItem extends ConsumerWidget {
  const TunStackItem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stack = ref.watch(
      patchClashConfigProvider.select((state) => state.tun.stack),
    );
    return ConfigOptionsItem<TunStack>(
      title: (l) => l.stackMode,
      subtitle: (l) => switch (stack) {
        TunStack.mips => 'Lightweight default; supports TCP congestion control.',
        TunStack.gvisor => 'Most compatible; uses more memory.',
        TunStack.system => 'Uses the system network stack.',
        TunStack.mixed => 'Combines system TCP with gVisor UDP.',
      },
      options: TunStack.values,
      textBuilder: (stack) => stack.name,
      selector: patchClashConfigProvider.select((state) => state.tun.stack),
      onChanged: _tunWriter((state, value) => state.copyWith.tun(stack: value)),
    );
  }
}

/// Where the WebRTC discovery traffic goes.
///
/// Unlike the rows above it, this one is not a core setting: it decides which
/// rules are placed ahead of the profile's own, so it is stored with the app
/// settings rather than in the patch config.
class WebrtcGuardItem extends ConsumerWidget {
  const WebrtcGuardItem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ConfigOptionsItem<WebrtcGuard>(
      title: (l) => l.webrtcGuard,
      subtitle: (l) => switch (ref.watch(
        appSettingProvider.select((state) => state.webrtcGuard),
      )) {
        WebrtcGuard.block => 'Blocks address discovery; some calls may fail.',
        WebrtcGuard.proxy => 'Routes discovery through a UDP-capable node.',
        WebrtcGuard.off => 'Follows the profile rules.',
      },
      options: WebrtcGuard.values,
      textBuilder: (guard) => '${guard.label} · ${switch (guard) {
        WebrtcGuard.block => 'safest; some calls may fail',
        WebrtcGuard.proxy => 'node must support UDP',
        WebrtcGuard.off => 'follow profile rules',
      }}',
      selector: appSettingProvider.select((state) => state.webrtcGuard),
      onChanged: (ref, value) => ref
          .read(appSettingProvider.notifier)
          .update((state) => state.copyWith(webrtcGuard: value)),
    );
  }
}

class InterfaceNameModeItem extends ConsumerWidget {
  const InterfaceNameModeItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final appLocalizations = context.appLocalizations;
    return ConfigOptionsItem<InterfaceNameMode>(
      title: (l) => l.interfaceNameMode,
      options: InterfaceNameMode.values,
      textBuilder: (mode) => switch (mode) {
        InterfaceNameMode.clear => appLocalizations.interfaceNameModeClear,
        InterfaceNameMode.follow => appLocalizations.interfaceNameModeFollow,
        InterfaceNameMode.custom => appLocalizations.interfaceNameModeCustom,
      },
      selector: patchClashConfigProvider.select(
        (state) => state.interfaceNameMode,
      ),
      onChanged: _tunWriter(
        (state, value) => state.copyWith(interfaceNameMode: value),
      ),
    );
  }
}

class InterfaceNameItem extends ConsumerWidget {
  const InterfaceNameItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return ConfigTextItem(
      title: (l) => l.interfaceName,
      maxLength: TextInputLimits.name,
      selector: patchClashConfigProvider.select((state) => state.interfaceName),
      onChanged: _tunWriter(
        (state, value) => state.copyWith(interfaceName: value.trim()),
      ),
    );
  }
}

class BypassPrivateRouteItem extends ConsumerWidget {
  const BypassPrivateRouteItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return _networkToggle(
      title: (l) => l.bypassPrivateRoute,
      select: (state) => state.bypassPrivateRoute,
      update: (state, value) => state.copyWith(bypassPrivateRoute: value),
    );
  }
}

class BypassDomainItem extends ConsumerWidget {
  const BypassDomainItem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final enabled = system.isAndroid
        ? ref.watch(vpnSettingProvider.select((state) => state.systemProxy))
        : ref.watch(networkSettingProvider.select((state) => state.systemProxy));
    final items = ref.watch(
      networkSettingProvider.select((state) => state.bypassDomain),
    );
    final label = appLocalizations.bypassDomain;
    return Opacity(
      opacity: enabled ? 1 : 0.48,
      child: IgnorePointer(
        ignoring: !enabled,
        child: ListItem.open(
          title: Text(label),
          subtitle: Text(
            enabled
                ? items.isEmpty
                    ? appLocalizations.none
                    : appLocalizations.itemsCount(items.length)
                : 'Enable system proxy first',
          ),
          widget: ListEditView(
            title: label,
            items: items,
            itemMaxLength: TextInputLimits.domain,
            titleBuilder: (item) => Text(item),
          ),
          onChanged: (value) => _networkWriter<List<String>>(
            (state, value) => state.copyWith(bypassDomain: value),
          )(ref, List<String>.from(value as List)),
        ),
      ),
    );
  }
}

class RouteAddressItem extends ConsumerWidget {
  const RouteAddressItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return ConfigListEditItem(
      title: (l) => l.routeAddress,
      itemMaxLength: TextInputLimits.cidr,
      itemValidator: validateCidr,
      selector: patchClashConfigProvider.select(
        (state) => state.tun.routeAddress,
      ),
      onChanged: _tunWriter(
        (state, value) => state.copyWith.tun(routeAddress: value),
      ),
    );
  }
}

class LoopbackItem extends StatelessWidget {
  const LoopbackItem({super.key});

  @override
  Widget build(BuildContext context) {
    return ListItem(
      title: Text(context.appLocalizations.loopback),
      onTap: () {
        final executable = join(
          dirname(Platform.resolvedExecutable),
          'EnableLoopback.exe',
        );
        windows?.runas('"$executable"', '');
      },
    );
  }
}

const _maxUint32 = 0xFFFFFFFF;

class _NumberItem extends ConsumerWidget {
  const _NumberItem({
    required this.title,
    required this.select,
    required this.update,
    this.isSeconds = false,
    this.min = 0,
    this.max = _maxUint32,
  });

  final ConfigLabel title;
  final int Function(PatchClashConfig state) select;
  final _TunUpdate<int> update;
  final bool isSeconds;
  final int min;
  final int max;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final label = title(appLocalizations);
    final value = ref.watch(patchClashConfigProvider.select(select));
    final isMtu = label == 'MTU';
    return ListItem.input(
      title: Text(label),
      subtitle: isMtu
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('$value'),
                Text(
                  value < 1280 || value > 1500
                      ? 'Warning: recommended range 1280–1500'
                      : 'Suggested: 1280–1500',
                  style: value < 1280 || value > 1500
                      ? TextStyle(color: context.colorScheme.error)
                      : null,
                ),
              ],
            )
          : Text(
              isSeconds ? appLocalizations.secondsCount(value) : '$value',
            ),
      dialogTitle: label,
      value: '$value',
      resetValue: '${select(defaultClashConfig)}',
      suffixText: isSeconds ? appLocalizations.seconds : null,
      maxLength: TextInputLimits.number,
      keyboardType: TextInputType.number,
      validator: (value) {
        final number = int.tryParse(value?.trim() ?? '');
        if (number == null) {
          return appLocalizations.numberTip(label);
        }
        return number < min || number > max
            ? appLocalizations.numberRangeTip(label, '$min', '$max')
            : null;
      },
      onChanged: (value) {
        if (value == null) {
          return;
        }
        ref
            .read(patchClashConfigProvider.notifier)
            .update((state) => update(state, int.parse(value.trim())));
      },
    );
  }
}

// Android's VPN service starts from these rows; the desktop TUN takes the
// same keys as overrides, so a profile's own values apply unless picked.
List<Widget> tunItems({required bool isMipsStack}) {
  return [
    _NumberItem(
      title: (l) => 'MTU',
      min: minTunMtu,
      max: maxTunMtu,
      select: (state) => state.tun.mtu,
      update: (state, value) => state.copyWith.tun(mtu: value),
    ),
    if (isMipsStack)
      ConfigOptionsItem<String>(
        title: (l) => l.congestionController,
        options: congestionControllers,
        textBuilder: (value) => value,
        selector: patchClashConfigProvider.select(
          (state) => state.tun.congestionController,
        ),
        onChanged: _tunWriter(
          (state, value) => state.copyWith.tun(congestionController: value),
        ),
      ),
    const RouteAddressItem(),
    ConfigListEditItem(
      title: (l) => l.routeExcludeAddress,
      itemMaxLength: TextInputLimits.cidr,
      itemValidator: validateCidr,
      selector: patchClashConfigProvider.select(
        (state) => state.tun.routeExcludeAddress,
      ),
      onChanged: _tunWriter(
        (state, value) => state.copyWith.tun(routeExcludeAddress: value),
      ),
    ),
  ];
}

class TunSection extends ConsumerWidget {
  const TunSection({
    super.key,
    required this.isDesktop,
    required this.isLinux,
    required this.isWindows,
  });

  final bool isDesktop;
  final bool isLinux;
  final bool isWindows;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    if (!isDesktop) {
      final isMipsStack = ref.watch(
        patchClashConfigProvider.select(
          (state) => state.tun.stack == TunStack.mips,
        ),
      );
      return generateSection(
        title: appLocalizations.tun,
        items: tunItems(isMipsStack: isMipsStack),
        footer: appLocalizations.tunRouteDesc,
      );
    }
    final spec = appTunOverrideSpec(isLinux: isLinux, isWindows: isWindows);
    final picked = ref.watch(
      patchClashConfigProvider.select((state) => state.tunOverrideKeys),
    );
    final listed = [
      for (final key in spec.values)
        if (picked.contains(key)) key,
    ];
    void handleAdd() => showOverrideAddSheet(context, ref, spec);
    return generateAnimatedSection(
      title: appLocalizations.tun,
      items: [
        const BypassPrivateRouteItem(key: ValueKey(#bypassPrivateRoute)),
        for (final key in listed)
          OverrideEntry(key: ValueKey(key), spec: spec, overrideKey: key),
        if (listed.length < spec.values.length)
          FormRow(
            key: const ValueKey(#add),
            leading: EntryButton.add(onPressed: handleAdd),
            title: spec.target.addEntry(appLocalizations),
            titleStyle: TextStyle(color: context.colorScheme.primary),
            onPressed: handleAdd,
          ),
      ],
      footer: [
        appLocalizations.bypassPrivateRouteDesc,
        appLocalizations.tunOverrideDesc,
        ?spec.footerOf(listed, appLocalizations),
      ].join('\n'),
    );
  }
}

// mihomo keeps TCP keep-alive off on Android whatever the config says
// (component/keepalive), and only Linux honours a routing mark.
List<Widget> outboundItems({required bool isDesktop, required bool isLinux}) {
  return [
    if (isDesktop) ...[
      ConfigToggleItem(
        title: (l) => l.disableKeepAlive,
        selector: patchClashConfigProvider.select(
          (state) => state.disableKeepAlive,
        ),
        onChanged: _tunWriter(
          (state, value) => state.copyWith(disableKeepAlive: value),
        ),
      ),
      _NumberItem(
        title: (l) => l.keepAliveIdle,
        isSeconds: true,
        select: (state) => state.keepAliveIdle,
        update: (state, value) => state.copyWith(keepAliveIdle: value),
      ),
      _NumberItem(
        title: (l) => l.keepAliveIntervalDesc,
        isSeconds: true,
        select: (state) => state.keepAliveInterval,
        update: (state, value) => state.copyWith(keepAliveInterval: value),
      ),
    ],
    if (isLinux)
      _NumberItem(
        title: (l) => l.routingMark,
        select: (state) => state.routingMark,
        update: (state, value) => state.copyWith(routingMark: value),
      ),
  ];
}

List<Widget> networkOptionsItems({
  required bool isDesktop,
  required bool isMacOS,
  required bool isCustomInterfaceName,
}) {
  return [
    if (isDesktop) const TUNItem(),
    if (isMacOS) const AutoSetSystemDnsItem(),
    const TunStackItem(),
    // mihomo's DefaultSocketHook ignores interface-name on Android
    // (core/lib.go installHooks, vendored dialer.go), so these rows only
    // apply on desktop.
    if (isDesktop) ...[
      const InterfaceNameModeItem(),
      if (isCustomInterfaceName) const InterfaceNameItem(),
    ],
  ];
}

class VpnSections extends ConsumerWidget {
  const VpnSections({
    super.key,
    this.advancedExpanded = false,
    this.onAdvancedChanged,
  });

  final bool advancedExpanded;
  final ValueChanged<bool>? onAdvancedChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final authenticationEnable = ref.watch(
      networkSettingProvider.select((state) => state.authentication.enable),
    );
    final running = ref.watch(isStartProvider);
    final suspended = ref.watch(suspendProvider);
    final safeMode = ref.watch(safeModeProvider);
    final enabled = ref.watch(vpnSettingProvider.select((state) => state.enable));
    final options = ref.watch(vpnOptionsProvider).value;
    final runningOptions = ref.watch(runningVpnOptionsProvider);
    final restartRequired = system.isAndroid &&
        running &&
        options != null &&
        runningOptions != null &&
        options.effective != runningOptions.effective;

    return Column(
      children: [
        const SizedBox(height: 8),
        generateSection(
          items: [
            ConfigToggleItem(
              title: (l) => 'VPN',
              subtitle: (l) => running && enabled && !suspended && !safeMode
                  ? l.enabled
                  : l.disabled,
              selector: vpnSettingProvider.select((state) => state.enable),
              onChanged: _vpnWriter((state, value) => state.copyWith(enable: value)),
            ),
          ],
          footer: appLocalizations.vpnEnableDesc,
          leadingGap: false,
        ),
        if (restartRequired)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Material(
              color: context.colorScheme.secondaryContainer,
              shape: AppShape.md,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Expanded(child: Text(appLocalizations.vpnConfigChangeDetected)),
                    TextButton(
                      onPressed: () => ref.read(setupActionProvider.notifier).restartVpn(),
                      child: const Text('Apply and restart VPN'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        generateSection(
          title: appLocalizations.vpnBehavior,
          items: const [
            TakeoverScopeItem(),
            LocalNetworkItem(),
            AllowBypassItem(),
            PerAppItem(),
            VpnSystemProxyItem(),
            BypassDomainItem(),
            Ipv6Item(),
            DNSHijackingItem(),
          ],
          footer: authenticationEnable
              ? appLocalizations.authenticationSystemProxyDesc
              : null,
        ),
        const SizedBox(height: 8),
        generateSection(
          title: appLocalizations.webrtcGuard,
          items: const [WebrtcGuardItem()],
        ),
        const SizedBox(height: 8),
        generateSection(
          title: '${appLocalizations.advancedConfig} · recommended for advanced users only',
          items: [
            ListItem(
              title: Text(advancedExpanded ? 'Hide advanced settings' : 'Show advanced settings'),
              trailing: Text(advancedExpanded ? '⌃' : '⌄'),
              minTileHeight: 48,
              onTap: () => onAdvancedChanged?.call(!advancedExpanded),
            ),
            if (advancedExpanded) ...[
              const TunStackItem(),
              ...tunItems(
                isMipsStack: ref.watch(
                  patchClashConfigProvider.select((state) => state.tun.stack == TunStack.mips),
                ),
              ),
            ],
          ],
          footer: advancedExpanded ? appLocalizations.tunRouteDesc : null,
        ),
      ],
    );
  }
}

class SystemProxySection extends StatelessWidget {
  const SystemProxySection({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return generateSection(
      title: appLocalizations.system,
      items: [
        const SystemProxyItem(),
        if (system.isWindows) const LoopbackItem(),
      ],
    );
  }
}

class NetworkOptionsSection extends ConsumerWidget {
  const NetworkOptionsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCustomInterfaceName = ref.watch(
      patchClashConfigProvider.select(
        (state) => state.interfaceNameMode == InterfaceNameMode.custom,
      ),
    );
    final appLocalizations = context.appLocalizations;
    final footer = [
      if (system.isDesktop) ...[
        appLocalizations.tunDesc,
        if (isCustomInterfaceName) appLocalizations.interfaceNameDesc,
      ],
    ];
    return generateSection(
      title: appLocalizations.options,
      items: networkOptionsItems(
        isDesktop: system.isDesktop,
        isMacOS: system.isMacOS,
        isCustomInterfaceName: isCustomInterfaceName,
      ),
      footer: footer.isEmpty ? null : footer.join('\n'),
    );
  }
}

class NetworkListView extends StatefulWidget {
  const NetworkListView({super.key});

  @override
  State<NetworkListView> createState() => _NetworkListViewState();
}

class _NetworkListViewState extends State<NetworkListView> {
  bool _advancedExpanded = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16).copyWith(
        top: context.contentTopPadding,
        bottom: 16 + context.bottomInset,
      ),
      children: [
        if (system.isAndroid)
          VpnSections(
            advancedExpanded: _advancedExpanded,
            onAdvancedChanged: (value) => setState(() => _advancedExpanded = value),
          ),
        if (system.isDesktop) const SystemProxySection(),
        if (system.isDesktop) const NetworkOptionsSection(),
        if (system.isDesktop)
          TunSection(
            isDesktop: true,
            isLinux: system.isLinux,
            isWindows: system.isWindows,
          ),
        if (system.isDesktop)
          generateSection(
            title: context.appLocalizations.webrtcGuard,
            items: const [WebrtcGuardItem()],
          ),
        if (system.isDesktop)
          generateSection(
            title: context.appLocalizations.outbound,
            items: outboundItems(
              isDesktop: system.isDesktop,
              isLinux: system.isLinux,
            ),
          ),
      ],
    );
  }
}
