import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/ui/shape.dart';

class LiteHomeColors {
  static const accent = Color(0xFFF04B28);

  static Color inkOf(BuildContext context) => LitePalette.of(context).text;
  static Color mutedOf(BuildContext context) => LitePalette.of(context).muted;
  static Color glassBorderOf(BuildContext context) =>
      LitePalette.of(context).border;
}

class LiteDashboardView extends ConsumerWidget {
  const LiteDashboardView({
    super.key,
    required this.onNavigate,
    required this.onOpenSubscriptions,
    required this.onToggleProxy,
    required this.connectionBusy,
  });

  final ValueChanged<int> onNavigate;
  final Future<void> Function() onOpenSubscriptions;
  final Future<void> Function() onToggleProxy;
  final bool connectionBusy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRunning = ref.watch(
      proxyStateProvider.select((state) => state.isStart),
    );
    final coreStatus = ref.watch(coreStatusProvider);
    final runTime = ref.watch(runTimeProvider);
    final profile = ref.watch(currentProfileProvider);
    final groups = ref.watch(currentGroupsStateProvider).value;
    final rawGroups = ref.watch(groupsProvider);

    final group = groups.isEmpty ? null : groups.first;
    final selectedName = group == null
        ? ''
        : _selectedName(group.name, profile, rawGroups);
    final delay = group == null || selectedName.isEmpty
        ? null
        : ref.watch(
            delayProvider(proxyName: selectedName, testUrl: group.testUrl),
          );
    final isTesting =
        group != null &&
        ref.watch(
          delayTestingGroupsProvider.select(
            (state) => state.contains(group.name),
          ),
        );

    final isConnecting = coreStatus == CoreStatus.connecting;
    final statusIcon = isRunning
        ? Icons.check_circle_outline_rounded
        : isConnecting
        ? Icons.sync_rounded
        : Icons.power_settings_new_rounded;
    final statusLabel = isRunning
        ? '代理已连接'
        : coreStatus == CoreStatus.connecting
        ? '正在连接'
        : '代理未连接';
    final headline = isRunning
        ? '连接稳定'
        : coreStatus == CoreStatus.connecting
        ? '正在建立连接'
        : '准备连接';

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          _BrandHeader(
            onOpenSubscriptions: () => unawaited(onOpenSubscriptions()),
            onOpenSettings: () => onNavigate(2),
          ),
          const SizedBox(height: 24),
          _ConnectionHeading(
            status: statusLabel,
            statusIcon: statusIcon,
            headline: headline,
          ),
          const SizedBox(height: 16),
          Center(
            child: _PowerButton(
              busy: connectionBusy || isConnecting,
              isRunning: isRunning,
              onTap: () => unawaited(onToggleProxy()),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              connectionBusy || isConnecting
                  ? '正在切换连接…'
                  : isRunning
                  ? '点击断开连接'
                  : '点击连接代理',
              style: TextStyle(
                color: LiteHomeColors.mutedOf(context),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 22),
          _StrategyPanel(
            group: group,
            selectedName: selectedName,
            delay: delay,
            isTesting: isTesting,
            runTime: runTime,
            onManageGroups: () => onNavigate(1),
            onOpenSubscriptions: () => unawaited(onOpenSubscriptions()),
          ),
        ],
      ),
    );
  }

  String _selectedName(String name, Profile? profile, List<Group> rawGroups) {
    final index = rawGroups.indexWhere((group) => group.name == name);
    final currentSelection = index < 0 ? null : rawGroups[index].now;
    if (currentSelection != null && currentSelection.isNotEmpty) {
      return currentSelection;
    }
    return profile?.selectedMap[name] ?? '';
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader({
    required this.onOpenSubscriptions,
    required this.onOpenSettings,
  });

  final VoidCallback onOpenSubscriptions;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRSuperellipse(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            'assets/images/icon.png',
            width: 38,
            height: 38,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'Skyward',
          style: TextStyle(
            color: LiteHomeColors.inkOf(context),
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: -.5,
          ),
        ),
        const Spacer(),
        _HeaderAction(
          tooltip: '订阅与配置',
          icon: Icons.cloud_sync_outlined,
          onTap: onOpenSubscriptions,
        ),
        const SizedBox(width: 7),
        _HeaderAction(
          tooltip: '设置',
          icon: Icons.settings_outlined,
          onTap: onOpenSettings,
        ),
      ],
    );
  }
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Tooltip(
      message: tooltip,
      child: Material(
        color: palette.surface.withOpacity(palette.isDark ? .70 : .62),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 42,
            height: 42,
            child: Icon(icon, color: palette.text, size: 21),
          ),
        ),
      ),
    );
  }
}

class _ConnectionHeading extends StatelessWidget {
  const _ConnectionHeading({
    required this.status,
    required this.statusIcon,
    required this.headline,
  });

  final String status;
  final IconData statusIcon;
  final String headline;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final statusColor = palette.muted;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(statusIcon, size: 16, color: statusColor),
            const SizedBox(width: 8),
            Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        Text(
          headline,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: palette.text,
            fontSize: 31,
            height: 1.15,
            fontWeight: FontWeight.w800,
            letterSpacing: -.7,
          ),
        ),
      ],
    );
  }
}

class _PowerButton extends StatelessWidget {
  const _PowerButton({
    required this.busy,
    required this.isRunning,
    required this.onTap,
  });

  final bool busy;
  final bool isRunning;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Container(
      width: 164,
      height: 164,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: palette.surface.withOpacity(palette.isDark ? .60 : .58),
        border: Border.all(
          color: Colors.white.withOpacity(palette.isDark ? .18 : .82),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(palette.isDark ? .28 : .10),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.white.withOpacity(palette.isDark ? .10 : .64),
            blurRadius: 1,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: Ink(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: LiteHomeColors.accent,
          ),
          child: Stack(
            children: [
              Positioned(
                top: 15,
                left: 38,
                child: IgnorePointer(
                  child: Container(
                    width: 38,
                    height: 3,
                    decoration: ShapeDecoration(
                      color: Colors.white.withOpacity(.42),
                      shape: AppShape.full,
                    ),
                  ),
                ),
              ),
              InkWell(
                customBorder: const CircleBorder(),
                onTap: busy ? null : onTap,
                child: Center(
                  child: busy
                      ? const SizedBox(
                          width: 34,
                          height: 34,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: Colors.white,
                          ),
                        )
                      : AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          child: Icon(
                            isRunning
                                ? Icons.check_rounded
                                : Icons.power_settings_new_rounded,
                            key: ValueKey(isRunning),
                            color: Colors.white,
                            size: 58,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StrategyPanel extends StatelessWidget {
  const _StrategyPanel({
    required this.group,
    required this.selectedName,
    required this.delay,
    required this.isTesting,
    required this.runTime,
    required this.onManageGroups,
    required this.onOpenSubscriptions,
  });

  final Group? group;
  final String selectedName;
  final int? delay;
  final bool isTesting;
  final int? runTime;
  final VoidCallback onManageGroups;
  final VoidCallback onOpenSubscriptions;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    if (group == null) {
      return _GlassPanel(
        padding: const EdgeInsets.fromLTRB(17, 16, 16, 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '策略组',
              style: TextStyle(
                color: palette.muted,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '暂无策略组',
              style: TextStyle(
                color: palette.text,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '先添加或切换订阅配置，再加载策略组。',
              style: TextStyle(
                color: palette.muted,
                fontSize: 12,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: onOpenSubscriptions,
              style: TextButton.styleFrom(
                foregroundColor: palette.accentInk,
                padding: EdgeInsets.zero,
              ),
              icon: const Icon(Icons.cloud_sync_outlined, size: 18),
              label: const Text('订阅与配置'),
            ),
          ],
        ),
      );
    }

    final currentDelay = isTesting ? null : delay;
    final delayText = isTesting
        ? '测速中…'
        : currentDelay == null
        ? '— ms'
        : '$currentDelay ms';
    final delayColor = palette.muted;

    return _GlassPanel(
      padding: const EdgeInsets.fromLTRB(17, 15, 16, 14),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '策略组',
              style: TextStyle(
                color: palette.muted,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 11),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group!.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: palette.text,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: ShapeDecoration(
                        color: palette.surface.withOpacity(.52),
                        shape: AppShape.full.copyWith(
                          side: BorderSide(color: palette.border),
                        ),
                      ),
                      child: Text(
                        '当前策略组',
                        style: TextStyle(
                          color: palette.muted,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          selectedName.isEmpty
                              ? Icons.radio_button_unchecked_rounded
                              : Icons.check_circle_outline_rounded,
                          color: palette.muted,
                          size: 15,
                        ),
                        const SizedBox(width: 7),
                        Flexible(
                          child: Text(
                            selectedName.isEmpty ? '未选择节点' : selectedName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: palette.text,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      delayText,
                      style: TextStyle(
                        color: delayColor,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1, color: palette.border.withOpacity(.68)),
          ),
          Row(
            children: [
              InkWell(
                customBorder: AppShape.md,
                onTap: onManageGroups,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 1),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '管理策略组',
                        style: TextStyle(
                          color: palette.text,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 3),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: palette.text,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              _SmallStat(
                label: '运行时长',
                value: runTime == null ? '—' : _formatDuration(runTime!),
              ),
              const SizedBox(width: 14),
              _SmallStat(
                label: '网络延迟',
                value: delayText,
                valueColor: delayColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SmallStat extends StatelessWidget {
  const _SmallStat({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: palette.muted,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? palette.text,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _GlassPanel extends StatelessWidget {
  const _GlassPanel({
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return LitePanel(child: child, padding: padding, radius: 25);
  }
}

String _formatDuration(int milliseconds) {
  final duration = Duration(milliseconds: milliseconds);
  final hours = duration.inHours.toString().padLeft(2, '0');
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$hours:$minutes:$seconds';
}
