import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/state.dart';

import 'lite_style.dart';

class LiteDashboardView extends ConsumerWidget {
  const LiteDashboardView({
    super.key,
    required this.onNavigate,
    required this.onToggleProxy,
    required this.connectionBusy,
  });

  final ValueChanged<int> onNavigate;
  final Future<void> Function() onToggleProxy;
  final bool connectionBusy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = LitePalette.of(context);
    final isRunning = ref.watch(
      proxyStateProvider.select((state) => state.isStart),
    );
    final coreStatus = ref.watch(coreStatusProvider);
    final runTime = ref.watch(runTimeProvider);
    final profile = ref.watch(currentProfileProvider);
    final groups = ref.watch(currentGroupsStateProvider).value;
    final rawGroups = ref.watch(groupsProvider);
    final profiles = ref.watch(profilesProvider);

    final status = isRunning
        ? liteCopy(context, 'PROTECTED', '代理已保护')
        : coreStatus == CoreStatus.connecting
        ? liteCopy(context, 'STARTING', '正在启动')
        : liteCopy(context, 'READY', '待连接');
    final statusColor = isRunning
        ? palette.good
        : coreStatus == CoreStatus.connecting
        ? palette.warning
        : palette.muted;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 122),
        children: [
          LitePageHeading(
            eyebrow: 'SKYWARD  /  LITE',
            title: liteCopy(context, 'Your connection', '连接总览'),
            subtitle: liteCopy(
              context,
              'A focused control room for a steadier route.',
              '只保留代理核心：连接、策略组与订阅。',
            ),
            trailing: IconButton.filledTonal(
              tooltip: liteCopy(context, 'Settings', '设置'),
              onPressed: () => onNavigate(3),
              icon: const Icon(Icons.tune_rounded),
            ),
          ),
          _ConnectionCard(
            isRunning: isRunning,
            status: status,
            statusColor: statusColor,
            uptime: runTime,
            busy: connectionBusy,
            onPressed: () => onToggleProxy(),
          ),
          const SizedBox(height: 22),
          LiteSectionTitle(
            title: liteCopy(context, 'Strategy groups', '策略组'),
            actionLabel: liteCopy(context, 'All groups', '全部'),
            onAction: () => onNavigate(1),
          ),
          if (groups.isEmpty)
            LitePanel(
              child: Row(
                children: [
                  Icon(Icons.hub_outlined, color: palette.muted),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      liteCopy(
                        context,
                        'No active groups yet. Add or select a profile first.',
                        '暂无策略组，请先添加或切换订阅配置。',
                      ),
                      style: TextStyle(color: palette.muted, height: 1.35),
                    ),
                  ),
                  IconButton(
                    onPressed: () => onNavigate(2),
                    icon: Icon(Icons.arrow_forward_rounded, color: palette.text),
                  ),
                ],
              ),
            )
          else
            LitePanel(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
              child: Column(
                children: [
                  for (final (index, group) in groups.take(3).indexed) ...[
                    if (index > 0)
                      Divider(height: 1, color: palette.border, indent: 44),
                    _DashboardGroupRow(
                      name: group.name,
                      selectedName: _selectedName(
                        group.name,
                        profile,
                        rawGroups,
                      ),
                      nodeCount: group.all.length,
                      onTap: () => onNavigate(1),
                    ),
                  ],
                ],
              ),
            ),
          const SizedBox(height: 18),
          LiteSectionTitle(
            title: liteCopy(context, 'Subscription', '订阅状态'),
            actionLabel: liteCopy(context, 'Manage', '管理'),
            onAction: () => onNavigate(2),
          ),
          _SubscriptionSummary(
            profile: profile,
            profileCount: profiles.length,
            onTap: () => onNavigate(2),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.shield_moon_outlined, size: 17, color: palette.muted),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  liteCopy(
                    context,
                    'Ad filtering is optional in Settings.',
                    '广告过滤为可选项，可在设置中开启。',
                  ),
                  style: TextStyle(color: palette.muted, fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _selectedName(
    String name,
    Profile? profile,
    List<Group> rawGroups,
  ) {
    final index = rawGroups.indexWhere((group) => group.name == name);
    final currentSelection = index < 0 ? null : rawGroups[index].now;
    if (currentSelection != null && currentSelection.isNotEmpty) {
      return currentSelection;
    }
    return profile?.selectedMap[name] ?? '';
  }
}

class _ConnectionCard extends StatelessWidget {
  const _ConnectionCard({
    required this.isRunning,
    required this.status,
    required this.statusColor,
    required this.uptime,
    required this.busy,
    required this.onPressed,
  });

  final bool isRunning;
  final String status;
  final Color statusColor;
  final int? uptime;
  final bool busy;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final duration = uptime == null ? null : Duration(milliseconds: uptime!);
    return Container(
      padding: const EdgeInsets.all(21),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [palette.heroStart, palette.heroEnd],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(.07)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF12342B).withOpacity(.18),
            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  liteCopy(context, 'CONNECTION', '代理连接'),
                  style: const TextStyle(
                    color: Color(0xFFB3C7C5),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                  ),
                ),
              ),
              LiteStatusPill(
                label: status,
                color: statusColor,
                icon: isRunning ? Icons.check_circle_rounded : Icons.circle,
              ),
            ],
          ),
          const SizedBox(height: 19),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isRunning
                          ? liteCopy(context, 'Traffic is routed', '流量正在代理')
                          : liteCopy(context, 'Ready to connect', '准备好开始代理'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -.4,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      isRunning && duration != null
                          ? '${liteCopy(context, 'Connected for', '已连接')}  ${_formatDuration(duration)}'
                          : liteCopy(
                              context,
                              'Core and VPN are managed by the app.',
                              '连接由应用统一管理，不会另建代理栈。',
                            ),
                      style: const TextStyle(
                        color: Color(0xFFB3C7C5),
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Material(
                color: palette.accent,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: busy ? null : onPressed,
                  child: SizedBox(
                    width: 66,
                    height: 66,
                    child: Center(
                      child: busy
                          ? SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: palette.accentInk,
                              ),
                            )
                          : Icon(
                              isRunning
                                  ? Icons.stop_rounded
                                  : Icons.power_settings_new_rounded,
                              size: 31,
                              color: palette.accentInk,
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 19),
          Container(
            height: 1,
            color: Colors.white.withOpacity(.12),
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              Icon(Icons.lock_outline_rounded, size: 15, color: palette.good),
              const SizedBox(width: 7),
              Text(
                isRunning
                    ? liteCopy(context, 'VPN protection on', 'VPN 保护已开启')
                    : liteCopy(context, 'Tap power to start', '点击电源按钮开始'),
                style: const TextStyle(
                  color: Color(0xFFD9E7E4),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DashboardGroupRow extends StatelessWidget {
  const _DashboardGroupRow({
    required this.name,
    required this.selectedName,
    required this.nodeCount,
    required this.onTap,
  });

  final String name;
  final String selectedName;
  final int nodeCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: palette.accentSoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.route_rounded, size: 18, color: palette.text),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: palette.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    selectedName.isEmpty
                        ? liteCopy(context, 'Choose a route', '选择线路')
                        : selectedName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: palette.muted, fontSize: 11),
                  ),
                ],
              ),
            ),
            Text(
              '$nodeCount',
              style: TextStyle(
                color: palette.muted,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right_rounded, color: palette.muted, size: 20),
          ],
        ),
      ),
    );
  }
}

class _SubscriptionSummary extends StatelessWidget {
  const _SubscriptionSummary({
    required this.profile,
    required this.profileCount,
    required this.onTap,
  });

  final Profile? profile;
  final int profileCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final info = profile?.subscriptionInfo;
    final usage = info?.usage;
    final title = profile == null
        ? liteCopy(context, 'No subscription selected', '尚未选择订阅')
        : profile!.label.isNotEmpty
        ? profile!.label
        : liteCopy(context, 'Unnamed profile', '未命名配置');
    final used = info == null ? null : info.upload + info.download;
    final total = info?.total ?? 0;
    final expiry = info?.expireDate;
    final expiryText = expiry == null
        ? liteCopy(context, 'Usage data unavailable', '暂无流量与到期信息')
        : '${liteCopy(context, 'Expires', '到期')}  ${MaterialLocalizations.of(context).formatMediumDate(expiry)}';

    return LitePanel(
      padding: const EdgeInsets.all(17),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: palette.surfaceRaised,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.cloud_sync_rounded,
                    color: palette.text,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: palette.text,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '$profileCount ${liteCopy(context, 'profiles', '个配置')}',
                        style: TextStyle(color: palette.muted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_rounded, color: palette.muted, size: 19),
              ],
            ),
            if (info != null && total > 0) ...[
              const SizedBox(height: 17),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${liteFormatBytes(used ?? 0)}  /  ${liteFormatBytes(total)}',
                      style: TextStyle(
                        color: palette.text,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    '${((usage ?? 0) * 100).round()}%',
                    style: TextStyle(
                      color: palette.muted,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: usage,
                  minHeight: 6,
                  backgroundColor: palette.surfaceRaised,
                  color: palette.accent,
                ),
              ),
            ],
            const SizedBox(height: 11),
            Text(
              expiryText,
              style: TextStyle(color: palette.muted, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatDuration(Duration duration) {
  final hours = duration.inHours.toString().padLeft(2, '0');
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$hours:$minutes:$seconds';
}
