import 'dart:async';
import 'dart:io';

import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/features/form/form.dart';
import 'package:skyward/l10n/l10n.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/action.dart';
import 'package:skyward/providers/config.dart';
import 'package:skyward/ui/icons/icons.dart';
import 'package:skyward/ui/shape.dart';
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

const _systemProxyDesc = 'Set the HTTP proxy for the system';
const _dnsHijackingDesc = 'Skyward handles DNS resolution';
const _mtuHighWarning =
    'The current value is far above the common value 1500 and may cause '
    'network interruptions or stuttering.';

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
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final enabled = ref.watch(
      vpnSettingProvider.select((state) => state.enable),
    );
    return ListItem.toggle(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          const Text('VPN'),
          if (enabled)
            _StatusBadge(label: appLocalizations.running),
        ],
      ),
      subtitle: Text(appLocalizations.takeoverScopeDesc),
      value: enabled,
      onChanged: (value) => ref
          .read(vpnSettingProvider.notifier)
          .update((state) => state.copyWith(enable: value)),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return TonalChip(
      label: label,
      color: colorScheme.successContainer,
      foregroundColor: colorScheme.onSuccessContainer,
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
      subtitle: (l) => _systemProxyDesc,
      select: (state) => state.systemProxy,
      update: (state, value) => state.copyWith(systemProxy: value),
    );
  }
}

class SystemProxyItem extends ConsumerWidget {
  const SystemProxyItem({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return ConfigToggleItem(
      title: (l) => l.systemProxy,
      subtitle: (l) => _systemProxyDesc,
      selector: networkSettingProvider.select((state) => state.systemProxy),
      onChanged: _networkWriter(
        (state, value) => state.copyWith(systemProxy: value),
      ),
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
      subtitle: (l) => _dnsHijackingDesc,
      select: (state) => state.dnsHijacking,
      update: (state, value) => state.copyWith(dnsHijacking: value),
    );
  }
}

class TunStackItem extends ConsumerWidget {
  const TunStackItem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final stack = ref.watch(
      patchClashConfigProvider.select((state) => state.tun.stack),
    );
    return ListItem.options(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Text(appLocalizations.stackMode),
          _RestartBadge(label: appLocalizations.restartTag),
        ],
      ),
      subtitle: Text(_stackDesc(appLocalizations, stack)),
      options: TunStack.values,
      value: stack,
      textBuilder: (item) => item.name,
      onChanged: (value) => ref
          .read(patchClashConfigProvider.notifier)
          .update((state) => state.copyWith.tun(stack: value)),
    );
  }
}

String _stackDesc(AppLocalizations l, TunStack stack) => switch (stack) {
  TunStack.mips => l.stackMipsDesc,
  TunStack.gvisor => l.stackGvisorDesc,
  TunStack.system => l.stackSystemDesc,
  TunStack.mixed => l.stackMixedDesc,
};

/// Where the WebRTC discovery traffic goes.
///
/// Unlike the rows above it, this one is not a core setting: it decides which
/// rules are placed ahead of the profile's own, so it is stored with the app
/// settings rather than in the patch config.
class WebrtcGuardItem extends ConsumerWidget {
  const WebrtcGuardItem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final current = ref.watch(
      appSettingProvider.select((state) => state.webrtcGuard),
    );
    void select(WebrtcGuard value) => ref
        .read(appSettingProvider.notifier)
        .update((state) => state.copyWith(webrtcGuard: value));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListItem(
          title: Text(appLocalizations.webrtcGuard),
          subtitle: Text(appLocalizations.webrtcGuardShortDesc),
        ),
        const SizedBox(height: 12),
        SegmentedControl<WebrtcGuard>(
          segments: [
            for (final guard in WebrtcGuard.values)
              (guard, _guardLabel(appLocalizations, guard)),
          ],
          value: current,
          onChanged: select,
        ),
        const SizedBox(height: 12),
        Text(_guardDesc(appLocalizations, current)),
      ],
    );
  }
}

String _guardLabel(AppLocalizations l, WebrtcGuard guard) => switch (guard) {
  WebrtcGuard.block => l.webrtcGuardBlock,
  WebrtcGuard.proxy => l.webrtcGuardProxy,
  WebrtcGuard.off => l.webrtcGuardOff,
};

String _guardDesc(AppLocalizations l, WebrtcGuard guard) => switch (guard) {
  WebrtcGuard.block => l.webrtcBlockedSafe,
  WebrtcGuard.proxy => l.webrtcProxyUdp,
  WebrtcGuard.off => l.webrtcFollowRules,
};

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
  Widget build(BuildContext context, ref) {
    return ConfigListEditItem(
      title: (l) => l.bypassDomain,
      subtitle: (l) => l.bypassDomainDesc,
      itemMaxLength: TextInputLimits.domain,
      selector: networkSettingProvider.select((state) => state.bypassDomain),
      onChanged: _networkWriter(
        (state, value) => state.copyWith(bypassDomain: value),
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
        windows?.runas(
          '"${join(dirname(Platform.resolvedExecutable), "EnableLoopback.exe")}"',
          '',
        );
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
  });

  final ConfigLabel title;
  final int Function(PatchClashConfig state) select;
  final _TunUpdate<int> update;
  final bool isSeconds;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final label = title(appLocalizations);
    final value = ref.watch(patchClashConfigProvider.select(select));
    return ListItem.input(
      title: Text(label),
      subtitle: Text(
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
        return number < 0 || number > _maxUint32
            ? appLocalizations.numberRangeTip(label, '0', '$_maxUint32')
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

class _MtuItem extends ConsumerWidget {
  const _MtuItem();

  static const _suggestedMin = 1280;
  static const _suggestedMax = 1500;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final colorScheme = context.colorScheme;
    final value = ref.watch(patchClashConfigProvider.select((s) => s.tun.mtu));
    final outOfSuggested = value < _suggestedMin || value > _suggestedMax;
    final hintColor = outOfSuggested
        ? colorScheme.warning
        : colorScheme.onSurfaceVariant;
    final tooHigh = value > _suggestedMax;
    void restoreDefault() => ref
        .read(patchClashConfigProvider.notifier)
        .update((state) => state.copyWith.tun(mtu: defaultTunMtu));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListItem.input(
          title: const Text('MTU'),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$value'),
              Text(
                appLocalizations.mtuRangeHint,
                style: AppTextStyle.caption1
                    .of(context)
                    .copyWith(color: hintColor),
              ),
            ],
          ),
          dialogTitle: 'MTU',
          value: '$value',
          resetValue: '$defaultTunMtu',
          maxLength: TextInputLimits.number,
          keyboardType: TextInputType.number,
          validator: (input) {
            final number = int.tryParse(input?.trim() ?? '');
            if (number == null) return appLocalizations.numberTip('MTU');
            return number < minTunMtu || number > maxTunMtu
                ? appLocalizations.numberRangeTip(
                    'MTU',
                    '$minTunMtu',
                    '$maxTunMtu',
                  )
                : null;
          },
          onChanged: (input) {
            if (input == null) return;
            ref
                .read(patchClashConfigProvider.notifier)
                .update(
                  (state) => state.copyWith.tun(mtu: int.parse(input.trim())),
                );
          },
        ),
        if (tooHigh) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: colorScheme.errorContainer,
              borderRadius: BorderRadius.circular(AppCorner.lg),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _mtuHighWarning,
                    style: AppTextStyle.caption1
                        .of(context)
                        .copyWith(color: colorScheme.onErrorContainer),
                  ),
                ),
                const SizedBox(width: 12),
                TonalButton(
                  label: appLocalizations.restoreDefault,
                  onPressed: restoreDefault,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// Android's VPN service starts from these rows; the desktop TUN takes the
// same keys as overrides, so a profile's own values apply unless picked.
List<Widget> tunItems({required bool isMipsStack}) {
  return [
    const _MtuItem(),
    if (isMipsStack)
      _RestartTagged(
        child: ConfigOptionsItem<String>(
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
      ),
    const RouteAddressItem(),
    _RestartTagged(
      child: ConfigListEditItem(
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
    ),
  ];
}

class _RestartTagged extends StatelessWidget {
  const _RestartTagged({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 4),
          child: _RestartBadge(label: appLocalizations.restartTag),
        ),
        child,
      ],
    );
  }
}

class _RestartBadge extends StatelessWidget {
  const _RestartBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: ShapeDecoration(
        color: colorScheme.primaryContainer,
        shape: AppShape.full,
      ),
      child: Text(
        label,
        style: AppTextStyle.caption2
            .of(context)
            .copyWith(color: colorScheme.primary),
      ),
    );
  }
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
  const VpnSections({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final authenticationEnable = ref.watch(
      networkSettingProvider.select((state) => state.authentication.enable),
    );
    return Column(
      children: [
        generateSection(
          items: const [VPNItem()],
          footer: appLocalizations.vpnEnableDesc,
          leadingGap: false,
        ),
        generateSection(
          title: appLocalizations.trafficProcessing,
          items: const [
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
        const BypassDomainItem(),
        if (system.isWindows) const LoopbackItem(),
      ],
      footer: appLocalizations.bypassDomainDesc,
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

class NetworkListView extends ConsumerStatefulWidget {
  const NetworkListView({super.key});

  @override
  ConsumerState<NetworkListView> createState() => _NetworkListViewState();
}

class _NetworkListViewState extends ConsumerState<NetworkListView> {
  var _restartDirty = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual(patchClashConfigProvider, (previous, next) {
      if (_restartRelevant(previous, next)) _markRestartDirty();
    });
    ref.listenManual(vpnSettingProvider, (previous, next) {
      if (previous?.dnsHijacking != next.dnsHijacking) _markRestartDirty();
    });
  }

  bool _restartRelevant(PatchClashConfig? previous, PatchClashConfig next) {
    final a = previous?.tun;
    final b = next.tun;
    return a?.stack != b.stack ||
        a?.mtu != b.mtu ||
        a?.congestionController != b.congestionController ||
        a?.routeAddress != b.routeAddress ||
        a?.routeExcludeAddress != b.routeExcludeAddress;
  }

  void _markRestartDirty() {
    if (!mounted) return;
    setState(() => _restartDirty = true);
  }

  Future<void> _applyAndRestart() async {
    final setup = ref.read(setupActionProvider.notifier);
    await setup.applyProfile(force: true);
    await setup.restartVpn();
    if (!mounted) return;
    setState(() => _restartDirty = false);
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final isCustomInterfaceName = ref.watch(
      patchClashConfigProvider.select(
        (state) => state.interfaceNameMode == InterfaceNameMode.custom,
      ),
    );
    final isMipsStack = ref.watch(
      patchClashConfigProvider.select(
        (state) => state.tun.stack == TunStack.mips,
      ),
    );
    final desktop = system.isDesktop;
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16).copyWith(
        top: context.contentTopPadding,
        bottom: 16 + context.bottomInset,
      ),
      children: [
        if (_restartDirty) _RestartBanner(onApply: _applyAndRestart),
        if (system.isAndroid) const VpnSections(),
        if (desktop) const SystemProxySection(),
        generateSection(
          title: appLocalizations.privacy,
          items: const [WebrtcGuardItem()],
          footer: appLocalizations.webrtcGuardDesc,
        ),
        _AdvancedSection(
          children: [
            const TunStackItem(),
            ...tunItems(isMipsStack: isMipsStack),
            if (desktop) const TUNItem(),
            if (system.isMacOS) const AutoSetSystemDnsItem(),
            if (desktop) const InterfaceNameModeItem(),
            if (desktop && isCustomInterfaceName) const InterfaceNameItem(),
          ],
        ),
        generateSection(
          title: appLocalizations.outbound,
          items: outboundItems(isDesktop: desktop, isLinux: system.isLinux),
        ),
      ],
    );
  }
}

class _AdvancedSection extends StatefulWidget {
  const _AdvancedSection({required this.children});

  final List<Widget> children;

  @override
  State<_AdvancedSection> createState() => _AdvancedSectionState();
}

class _AdvancedSectionState extends State<_AdvancedSection> {
  var _open = false;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final colorScheme = context.colorScheme;
    return generateSection(
      items: [
        ListItem(
          title: Row(
            children: [
              Expanded(child: Text(appLocalizations.advanced)),
              TonalChip(
                label: appLocalizations.advancedHint,
                color: colorScheme.errorContainer,
                foregroundColor: colorScheme.onErrorContainer,
              ),
            ],
          ),
          trailing: AnimatedRotation(
            duration: const Duration(milliseconds: 150),
            turns: _open ? 0.5 : 0,
            child: const GlyphIcon(AppGlyphs.chevronDown, size: 20),
          ),
          onTap: () => setState(() => _open = !_open),
        ),
        if (_open) ...widget.children,
      ],
    );
  }
}

class _RestartBanner extends StatelessWidget {
  const _RestartBanner({required this.onApply});

  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final colorScheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: colorScheme.primaryContainer,
        shape: AppShape.xl,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  appLocalizations.restartPending,
                  style: AppTextStyle.subheadline.of(context),
                ),
              ),
              TonalButton(
                label: appLocalizations.applyRestartVpn,
                onPressed: onApply,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
