import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/ui/shape.dart';
import 'package:skyward/widgets/icon.dart';

import 'lite_style.dart';

class LiteGroupsView extends ConsumerWidget {
  const LiteGroupsView({super.key, required this.onOpenSubscriptions});

  final Future<void> Function() onOpenSubscriptions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = LitePalette.of(context);
    final groups = ref.watch(currentGroupsStateProvider).value;
    final rawGroups = ref.watch(groupsProvider);
    final profile = ref.watch(currentProfileProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 122),
        children: [
          LitePageHeading(
            eyebrow: 'ROUTING  /  CONTROL',
            title: liteCopy(context, 'Nodes & strategy groups', '节点与策略组'),
            subtitle: liteCopy(
              context,
              'Choose a route per group. The existing core handles switching and connection resets.',
              '每个策略组独立选路；切换与连接重置由现有代理核心处理。',
            ),
            trailing: IconButton.filledTonal(
              tooltip: liteCopy(context, 'Refresh groups', '刷新策略组'),
              onPressed: () {
                unawaited(
                  ref.read(proxiesActionProvider.notifier).updateGroups(),
                );
              },
              icon: const Icon(Icons.refresh_rounded),
            ),
          ),
          if (groups.isEmpty)
            LitePanel(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.hub_outlined, size: 28, color: palette.muted),
                  const SizedBox(height: 14),
                  Text(
                    liteCopy(context, 'No strategy groups yet', '还没有策略组'),
                    style: TextStyle(
                      color: palette.text,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    profile == null
                        ? liteCopy(
                            context,
                            'Add a subscription profile to load its groups.',
                            '先添加一个订阅配置，加载其中的策略组。',
                          )
                        : liteCopy(
                            context,
                            'Refresh groups after the profile has loaded.',
                            '配置已选中；配置加载后可刷新策略组。',
                          ),
                    style: TextStyle(color: palette.muted, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => unawaited(onOpenSubscriptions()),
                    icon: const Icon(Icons.cloud_sync_rounded),
                    label: Text(
                      liteCopy(context, 'Open subscriptions', '前往订阅'),
                    ),
                  ),
                ],
              ),
            )
          else ...[
            Row(
              children: [
                _GroupCountBadge(
                  count: groups.length,
                  label: liteCopy(context, 'ACTIVE GROUPS', '个活动策略组'),
                ),
              ],
            ),
            const SizedBox(height: 13),
            for (final group in groups) ...[
              _StrategyGroupCard(
                group: group,
                selectedName: _selectedName(group, rawGroups, profile),
                onOpenPicker: group.type == GroupType.Selector
                    ? () => _openPicker(
                        context,
                        ref,
                        group,
                        _selectedName(group, rawGroups, profile),
                      )
                    : null,
              ),
              const SizedBox(height: 11),
            ],
          ],
        ],
      ),
    );
  }

  String _selectedName(Group group, List<Group> rawGroups, Profile? profile) {
    final raw = rawGroups.firstWhere(
      (item) => item.name == group.name,
      orElse: () => group,
    );
    final savedSelection = profile?.selectedMap[group.name] ?? '';
    return raw.getCurrentSelectedName(savedSelection);
  }

  Future<void> _openPicker(
    BuildContext context,
    WidgetRef ref,
    Group group,
    String selectedName,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => _ProxyPickerSheet(
        group: group,
        selectedName: selectedName,
        onSelected: (proxyName) {
          ref
              .read(proxiesActionProvider.notifier)
              .changeProxyDebounce(group.name, proxyName);
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }
}

class _GroupCountBadge extends StatelessWidget {
  const _GroupCountBadge({required this.count, required this.label});

  final int count;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: ShapeDecoration(
        color: palette.accentSoft,
        shape: AppShape.full.copyWith(
          side: BorderSide(color: Colors.white.withOpacity(.58)),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$count',
            style: TextStyle(
              color: palette.text,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(
              color: palette.muted,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: .7,
            ),
          ),
        ],
      ),
    );
  }
}

class _StrategyGroupCard extends ConsumerWidget {
  const _StrategyGroupCard({
    required this.group,
    required this.selectedName,
    required this.onOpenPicker,
  });

  final Group group;
  final String selectedName;
  final VoidCallback? onOpenPicker;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = LitePalette.of(context);
    final delay = ref.watch(
      delayProvider(proxyName: group.name, testUrl: group.testUrl),
    );
    final phase = ref.watch(
      delayTestPhaseProvider(proxyName: group.name, testUrl: group.testUrl),
    );
    final testing = ref.watch(
      delayTestingGroupsProvider.select((state) => state.contains(group.name)),
    );
    final manual = group.type == GroupType.Selector;
    return LitePanel(
      padding: EdgeInsets.zero,
      blurSigma: 14,
      child: ExpansionTile(
        key: PageStorageKey<String>('lite-strategy-group-${group.name}'),
        initiallyExpanded: false,
        tilePadding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 14, 14),
        backgroundColor: Colors.transparent,
        collapsedBackgroundColor: Colors.transparent,
        shape: const Border(),
        collapsedShape: const Border(),
        iconColor: palette.muted,
        collapsedIconColor: palette.muted,
        leading: Container(
          width: 48,
          height: 48,
          padding: const EdgeInsets.all(5),
          clipBehavior: Clip.antiAlias,
          decoration: ShapeDecoration(
            color: palette.surfaceRaised.withOpacity(.78),
            shape: AppShape.md.copyWith(
              side: BorderSide(color: palette.border.withOpacity(.78)),
            ),
          ),
          child: IconTheme.merge(
            data: const IconThemeData(size: 38),
            child: CommonTargetIcon(
              src: GroupIconSource.of(name: group.name, icon: group.icon),
              fallback: GroupBadge(name: group.name),
            ),
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    group.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: palette.text,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${group.all.length} ${liteCopy(context, 'routes', '条线路')}',
                    style: TextStyle(color: palette.muted, fontSize: 11),
                  ),
                ],
              ),
            ),
            if (!manual) LiteStatusPill(label: liteCopy(context, 'CORE', '核心')),
          ],
        ),
        children: [
          Column(
            children: [
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(15),
                  onTap: manual ? onOpenPicker : null,
                  child: Ink(
                    decoration: ShapeDecoration(
                      color: palette.surfaceRaised.withOpacity(.68),
                      shape: AppShape.all(15).copyWith(
                        side: BorderSide(
                          color: Colors.white.withOpacity(
                            palette.isDark ? .12 : .48,
                          ),
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.near_me_rounded,
                            size: 16,
                            color: palette.accent,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              selectedName.isEmpty
                                  ? liteCopy(
                                      context,
                                      manual
                                          ? 'No route selected'
                                          : 'Waiting for core',
                                      manual ? '尚未选择线路' : '等待核心选择',
                                    )
                                  : selectedName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: palette.text,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          if (manual)
                            Text(
                              liteCopy(context, 'CHANGE', '更改'),
                              style: TextStyle(
                                color: palette.muted,
                                fontSize: 9,
                                fontWeight: FontWeight.w900,
                                letterSpacing: .8,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (group.all.isNotEmpty) ...[
                const SizedBox(height: 10),
                for (final proxy in group.all.take(3)) ...[
                  _ProxyRouteTile(
                    proxy: proxy,
                    selected: proxy.name == selectedName,
                    testUrl: group.testUrl,
                    onTap: manual
                        ? () => ref
                              .read(proxiesActionProvider.notifier)
                              .changeProxyDebounce(group.name, proxy.name)
                        : null,
                  ),
                  const SizedBox(height: 6),
                ],
                if (group.all.length > 3)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: manual ? onOpenPicker : null,
                      child: Text(
                        liteCopy(
                          context,
                          'View all ${group.all.length} routes',
                          '查看全部 ${group.all.length} 条线路',
                        ),
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 10),
              Row(
                children: [
                  LiteStatusPill(
                    label: testing
                        ? liteCopy(context, 'TESTING', '测速中')
                        : phase != null
                        ? liteCopy(context, 'CHECKING', '检测中')
                        : delay == null
                        ? liteCopy(context, 'NOT TESTED', '未测速')
                        : '$delay ms',
                    icon: Icons.speed_rounded,
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: testing
                        ? null
                        : () => unawaited(
                            ref
                                .read(proxiesActionProvider.notifier)
                                .delayTestPageGroup(
                                  group.name,
                                  matchSearch: false,
                                ),
                          ),
                    icon: Icon(
                      testing
                          ? Icons.hourglass_top_rounded
                          : Icons.speed_rounded,
                      size: 16,
                    ),
                    label: Text(
                      liteCopy(
                        context,
                        testing ? 'Testing…' : 'Test routes',
                        testing ? '测速中…' : '测试线路',
                      ),
                    ),
                    style: TextButton.styleFrom(
                      foregroundColor: palette.text,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProxyPickerSheet extends ConsumerWidget {
  const _ProxyPickerSheet({
    required this.group,
    required this.selectedName,
    required this.onSelected,
  });

  final Group group;
  final String selectedName;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = LitePalette.of(context);
    return SafeArea(
      top: false,
      child: FractionallySizedBox(
        heightFactor: .82,
        child: ClipRSuperellipse(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: DecoratedBox(
              decoration: ShapeDecoration(
                shape: AppShape.top(28).copyWith(
                  side: BorderSide(
                    color: Colors.white.withOpacity(palette.isDark ? .22 : .88),
                  ),
                ),
                color: palette.surface.withOpacity(palette.isDark ? .90 : .86),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 9),
                  Container(
                    width: 38,
                    height: 4,
                    decoration: ShapeDecoration(
                      color: palette.muted.withOpacity(.45),
                      shape: AppShape.full,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 16, 13),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                group.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: palette.text,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${group.all.length} ${liteCopy(context, 'available routes', '条可用线路')}',
                                style: TextStyle(
                                  color: palette.muted,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(Icons.close_rounded, color: palette.muted),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: palette.border),
                  Expanded(
                    child: group.all.isEmpty
                        ? Center(
                            child: Text(
                              liteCopy(
                                context,
                                'No routes in this group.',
                                '此策略组暂无线路。',
                              ),
                              style: TextStyle(color: palette.muted),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                            itemCount: group.all.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 7),
                            itemBuilder: (context, index) {
                              final proxy = group.all[index];
                              final selected = proxy.name == selectedName;
                              return _ProxyRouteTile(
                                proxy: proxy,
                                selected: selected,
                                testUrl: group.testUrl,
                                onTap: () => onSelected(proxy.name),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProxyRouteTile extends ConsumerWidget {
  const _ProxyRouteTile({
    required this.proxy,
    required this.selected,
    required this.testUrl,
    required this.onTap,
  });

  final Proxy proxy;
  final bool selected;
  final String? testUrl;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = LitePalette.of(context);
    final delay = ref.watch(
      delayProvider(proxyName: proxy.name, testUrl: testUrl),
    );
    final phase = ref.watch(
      delayTestPhaseProvider(proxyName: proxy.name, testUrl: testUrl),
    );
    final delayColor = palette.muted;

    final shape = AppShape.all(17).copyWith(
      side: BorderSide(
        color: selected
            ? palette.accent.withOpacity(.40)
            : Colors.white.withOpacity(palette.isDark ? .12 : .66),
      ),
    );
    return Material(
      color: selected
          ? palette.accentSoft.withOpacity(.88)
          : palette.surface.withOpacity(.46),
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: selected ? palette.accentInk : palette.muted,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      proxy.name,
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
                      proxy.type.toUpperCase(),
                      style: TextStyle(
                        color: palette.muted,
                        fontSize: 9,
                        letterSpacing: .8,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              if (phase != null)
                SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: palette.muted,
                  ),
                )
              else
                Text(
                  delay == null ? '—' : '$delay ms',
                  style: TextStyle(
                    color: delayColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
