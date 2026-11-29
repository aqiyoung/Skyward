import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/l10n/l10n.dart';
import 'package:skyward/providers/app.dart';
import 'package:skyward/providers/config.dart';
import 'package:skyward/providers/core.dart';
import 'package:skyward/state.dart';
import 'package:skyward/views/config/dns_leak.dart';

class LiteDiagnosticsView extends ConsumerStatefulWidget {
  const LiteDiagnosticsView({super.key});

  @override
  ConsumerState<LiteDiagnosticsView> createState() =>
      _LiteDiagnosticsViewState();
}

class _LiteDiagnosticsViewState extends ConsumerState<LiteDiagnosticsView> {
  int? _databaseSize;
  int? _tempSize;
  String? _coreVersion;
  bool _showDnsCheck = false;

  @override
  void initState() {
    super.initState();
    unawaited(_measure());
    if (ref.read(coreStatusProvider) == CoreStatus.connected) {
      unawaited(_loadCoreVersion());
    }
  }

  Future<void> _measure() async {
    try {
      final databaseSize = await pathSize(await appPath.databasePath);
      final tempSize = await pathSize(await appPath.tempPath);
      if (!mounted) return;
      setState(() {
        _databaseSize = databaseSize;
        _tempSize = tempSize;
      });
    } catch (error) {
      commonPrint.log('Lite diagnostics storage unavailable: $error');
    }
  }

  Future<void> _loadCoreVersion() async {
    try {
      final version = await ref.read(coreHandlerProvider).coreVersion();
      if (!mounted || version.isEmpty) return;
      setState(() => _coreVersion = version);
    } catch (error) {
      commonPrint.log('Lite diagnostics core version unavailable: $error');
    }
  }

  String _statusText(AppLocalizations l, CoreStatus status) => switch (status) {
    CoreStatus.connected => l.connected,
    CoreStatus.connecting => l.connecting,
    CoreStatus.disconnected => l.disconnected,
  };

  Color _statusColor(LitePalette palette, CoreStatus status) =>
      switch (status) {
        CoreStatus.connected => palette.good,
        CoreStatus.connecting => palette.warning,
        CoreStatus.disconnected => palette.muted,
      };

  Widget _infoRow(BuildContext context, String label, String value) {
    final palette = LitePalette.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: palette.muted,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: palette.text,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _rows(BuildContext context, List<(String, String)> rows) {
    final palette = LitePalette.of(context);
    return Column(
      children: [
        for (var index = 0; index < rows.length; index++) ...[
          _infoRow(context, rows[index].$1, rows[index].$2),
          if (index != rows.length - 1)
            Divider(height: 1, color: palette.border.withOpacity(.66)),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(coreStatusProvider, (_, status) {
      if (status == CoreStatus.connected && _coreVersion == null) {
        unawaited(_loadCoreVersion());
      }
    });
    final l = context.appLocalizations;
    final palette = LitePalette.of(context);
    final config = ref.watch(patchClashConfigProvider);
    final status = ref.watch(coreStatusProvider);
    final version = _coreVersion ?? globalState.coreVersion;
    final packageVersion = globalState.hasPackageInfo
        ? globalState.packageInfo.labeledVersion
        : '';
    final statusLabel = _statusText(l, status);
    final versionValue = version.isEmpty ? l.noData : version;

    return LiteSubpageScaffold(
      title: liteCopy(context, 'Diagnostics', '诊断'),
      subtitle: liteCopy(
        context,
        'Live core and network health details.',
        '核心与网络的实时状态信息。',
      ),
      icon: Icons.fact_check_outlined,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 26),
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
                          liteCopy(context, 'Core status', '核心状态'),
                          style: TextStyle(
                            color: palette.text,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          liteCopy(context, 'Skyward Lite', 'Skyward Lite'),
                          style: TextStyle(color: palette.muted, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  LiteStatusPill(
                    label: statusLabel,
                    color: _statusColor(palette, status),
                    icon: status == CoreStatus.connected
                        ? Icons.check_circle_rounded
                        : status == CoreStatus.connecting
                        ? Icons.sync_rounded
                        : Icons.remove_circle_outline_rounded,
                  ),
                ],
              ),
            ),
          ),
          LiteGlassSection(
            title: liteCopy(context, 'Runtime', '运行信息'),
            subtitle: liteCopy(
              context,
              'Values are read from the active core and app.',
              '数据来自当前运行的核心和应用。',
            ),
            child: _rows(context, [
              (l.coreVersion, versionValue),
              (l.coreStatus, statusLabel),
              (l.mixedPort, '${config.mixedPort}'),
              (l.tun, config.tun.enable ? l.enabled : l.disabled),
              (
                liteCopy(context, 'App version', '应用版本'),
                packageVersion.isEmpty ? l.noData : 'v$packageVersion',
              ),
            ]),
          ),
          LiteGlassSection(
            title: liteCopy(context, 'Storage', '存储'),
            subtitle: liteCopy(
              context,
              'Database and temporary files on this device.',
              '本机数据库与临时文件占用。',
            ),
            child: _rows(context, [
              (
                l.database,
                _databaseSize == null
                    ? l.noData
                    : liteFormatBytes(_databaseSize!),
              ),
              (
                l.temporary,
                _tempSize == null ? l.noData : liteFormatBytes(_tempSize!),
              ),
            ]),
          ),
          LiteGlassSection(
            title: l.dnsLeakCheck,
            subtitle: liteCopy(
              context,
              'Run DNS and WebRTC probes on demand.',
              '按需执行 DNS 与 WebRTC 探测。',
            ),
            trailing: TextButton.icon(
              onPressed: () => setState(() => _showDnsCheck = !_showDnsCheck),
              icon: Icon(
                _showDnsCheck
                    ? Icons.expand_less_rounded
                    : Icons.play_arrow_rounded,
              ),
              label: Text(
                _showDnsCheck
                    ? liteCopy(context, 'Hide', '收起')
                    : liteCopy(context, 'Run check', '开始检测'),
              ),
            ),
            child: _showDnsCheck
                ? const DnsLeakCheck()
                : LiteActionRow(
                    icon: Icons.shield_moon_outlined,
                    title: liteCopy(context, 'DNS & WebRTC', 'DNS 与 WebRTC'),
                    subtitle: liteCopy(
                      context,
                      'Check tunnel capture, DNS answers and WebRTC exposure.',
                      '检查隧道接管、DNS 响应与 WebRTC 暴露。',
                    ),
                    onTap: () => setState(() => _showDnsCheck = true),
                  ),
          ),
        ],
      ),
    );
  }
}
