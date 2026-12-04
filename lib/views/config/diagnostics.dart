import 'dart:async';

import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/providers/app.dart';
import 'package:skyward/l10n/l10n.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/config.dart';
import 'package:skyward/providers/core.dart';
import 'package:skyward/state.dart';
import 'package:skyward/views/config/dns_leak.dart';
import 'package:skyward/views/page_large_title.dart';
import 'package:skyward/ui/ui.dart';
import 'package:skyward/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The few facts a reader is asked for when something misbehaves, on one page
/// they can read out, instead of a screenshot of four other screens.
class DiagnosticsView extends ConsumerStatefulWidget {
  const DiagnosticsView({super.key});

  @override
  ConsumerState<DiagnosticsView> createState() => _DiagnosticsViewState();
}

class _DiagnosticsViewState extends ConsumerState<DiagnosticsView> {
  int? _databaseSize;
  int? _tempSize;
  String? _coreVersion;

  @override
  void initState() {
    super.initState();
    unawaited(_measure());
    unawaited(_loadCoreVersion());
  }

  Future<void> _measure() async {
    final databaseSize = await pathSize(await appPath.databasePath);
    final tempSize = await pathSize(await appPath.tempPath);
    if (!mounted) {
      return;
    }
    setState(() {
      _databaseSize = databaseSize;
      _tempSize = tempSize;
    });
  }

  /// The core reports the version it was built with (`constant.Version`).
  /// Ask again here rather than trusting the copy filled in at init, so a
  /// restarted core is named by the build actually answering. A core that has
  /// not started yet leaves the row on whatever init cached, or on "no data".
  Future<void> _loadCoreVersion() async {
    try {
      final version = await ref.read(coreHandlerProvider).coreVersion();
      if (version.isEmpty || !mounted) {
        return;
      }
      setState(() => _coreVersion = version);
    } catch (error) {
      commonPrint.log('diagnostics core version unavailable: $error');
    }
  }

  String _coreStatusText(AppLocalizations appLocalizations, CoreStatus status) {
    return switch (status) {
      CoreStatus.connected => appLocalizations.connected,
      CoreStatus.connecting => appLocalizations.connecting,
      CoreStatus.disconnected => appLocalizations.disconnected,
    };
  }

  List<(String, String)> _rows(
    AppLocalizations appLocalizations,
    PatchClashConfig clashConfig,
    CoreStatus coreStatus,
  ) {
    final coreVersion = _coreVersion ?? globalState.coreVersion;
    return [
      (
        appLocalizations.coreVersion,
        coreVersion.isNotEmpty ? coreVersion : appLocalizations.noData,
      ),
      (
        appLocalizations.coreStatus,
        _coreStatusText(appLocalizations, coreStatus),
      ),
      (appLocalizations.mixedPort, '${clashConfig.mixedPort}'),
      (
        appLocalizations.tun,
        clashConfig.tun.enable
            ? appLocalizations.enabled
            : appLocalizations.disabled,
      ),
      (
        appLocalizations.database,
        _databaseSize?.traffic.show ?? appLocalizations.noData,
      ),
      (
        appLocalizations.temporary,
        _tempSize?.traffic.show ?? appLocalizations.noData,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final clashConfig = ref.watch(patchClashConfigProvider);
    final coreStatus = ref.watch(coreStatusProvider);
    final statusBarTop = MediaQuery.paddingOf(context).top;
    final facts = <(String, String)>[
      (
        appLocalizations.coreVersion,
        _rows(appLocalizations, clashConfig, coreStatus)[0].$2,
      ),
      (
        appLocalizations.coreStatus,
        _coreStatusText(appLocalizations, coreStatus),
      ),
      (appLocalizations.mixedPort, '${clashConfig.mixedPort}'),
      (
        appLocalizations.tun,
        clashConfig.tun.enable
            ? appLocalizations.enabled
            : appLocalizations.disabled,
      ),
    ];
    return CommonScaffold(
      title: appLocalizations.diagnostics,
      largeTitle: true,
      rowSeparators: false,
      body: PageLargeTitle(
        title: appLocalizations.diagnostics,
        statusBarTop: statusBarTop,
        subtitle: _StatusLine(status: coreStatus),
        body: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ).copyWith(bottom: 16 + context.bottomInset),
          children: [
            _OverviewCard(
              version: 'v${globalState.packageInfo.labeledVersion}',
            ),
            const SizedBox(height: 12),
            _FactGrid(facts: facts),
            const SizedBox(height: 16),
            const DnsLeakCheck(),
          ],
        ),
      ),
    );
  }
}

class _StatusLine extends StatelessWidget {
  const _StatusLine({required this.status});

  final CoreStatus status;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final connected = status == CoreStatus.connected;
    final color = connected
        ? context.colorScheme.primary
        : context.colorScheme.onSurfaceVariant;
    final text = switch (status) {
      CoreStatus.connected => appLocalizations.connected,
      CoreStatus.connecting => appLocalizations.connecting,
      CoreStatus.disconnected => appLocalizations.disconnected,
    };
    return Row(
      spacing: 8,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        Text(
          text,
          style: AppTextStyle.subheadline.of(context).copyWith(color: color),
        ),
      ],
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.version});

  final String version;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: SurfaceLevel.card.colorOf(colorScheme),
        shape: AppShape.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${context.appLocalizations.core} Skyward Core',
            style: AppTextStyle.headline.of(context),
          ),
          const SizedBox(height: 4),
          Text(
            context.appLocalizations.running,
            style: AppTextStyle.caption1
                .of(context)
                .copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(child: Text(appName)),
              Text(version, style: context.listSubtitleStyle),
            ],
          ),
        ],
      ),
    );
  }
}

class _FactGrid extends StatelessWidget {
  const _FactGrid({required this.facts});

  final List<(String, String)> facts;

  @override
  Widget build(BuildContext context) {
    const gap = 10.0;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - gap) / 2;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final fact in facts)
              SizedBox(
                width: width,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: ShapeDecoration(
                    color: SurfaceLevel.card.colorOf(context.colorScheme),
                    shape: AppShape.lg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fact.$1,
                        style: AppTextStyle.caption1
                            .of(context)
                            .copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        fact.$2,
                        style: AppTextStyle.subheadline.of(context),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
