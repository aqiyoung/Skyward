import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/views/profiles/add.dart';

import 'lite_style.dart';

class LiteSubscriptionsView extends ConsumerWidget {
  const LiteSubscriptionsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = LitePalette.of(context);
    final profiles = ref.watch(profilesProvider);
    final currentProfileId = ref.watch(currentProfileIdProvider);
    final loading = ref.watch(loadingProvider(LoadingTag.profiles));
    final updatingProfiles = ref.watch(
      updatingKeysProvider.select(
        (keys) => profiles.any((profile) => keys.contains(profile.updatingKey)),
      ),
    );
    final refreshing = loading || updatingProfiles;

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () => ref.read(profilesActionProvider.notifier).updateProfiles(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 122),
          children: [
            LitePageHeading(
              eyebrow: 'PROFILES  /  DATA',
              title: liteCopy(context, 'Subscriptions', '订阅与配置'),
              subtitle: liteCopy(
                context,
                'Keep profiles together; check quota, switch the active route source, or refresh.',
                '集中管理订阅、查看流量、切换当前配置，或手动更新。',
              ),
              trailing: IconButton.filledTonal(
                tooltip: liteCopy(context, 'Add profile', '添加配置'),
                onPressed: () => showAddProfilePage(context),
                icon: const Icon(Icons.add_rounded),
              ),
            ),
            if (profiles.isEmpty)
              LitePanel(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.cloud_off_rounded, size: 29, color: palette.muted),
                    const SizedBox(height: 14),
                    Text(
                      liteCopy(context, 'No profiles added', '还没有订阅配置'),
                      style: TextStyle(
                        color: palette.text,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      liteCopy(
                        context,
                        'Add a subscription or import a local profile to load strategy groups.',
                        '添加订阅或导入本地配置后，即可加载策略组。',
                      ),
                      style: TextStyle(color: palette.muted, height: 1.4),
                    ),
                    const SizedBox(height: 17),
                    FilledButton.icon(
                      onPressed: () => showAddProfilePage(context),
                      icon: const Icon(Icons.add_rounded),
                      label: Text(liteCopy(context, 'Add a profile', '添加配置')),
                    ),
                  ],
                ),
              )
            else ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${profiles.length} ${liteCopy(context, 'profiles', '个配置')}',
                      style: TextStyle(
                        color: palette.muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (refreshing)
                    SizedBox(
                      width: 17,
                      height: 17,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: palette.accent,
                      ),
                    )
                  else
                    Icon(Icons.swipe_down_rounded, color: palette.muted, size: 18),
                ],
              ),
              const SizedBox(height: 12),
              for (final profile in profiles) ...[
                _LiteProfileCard(
                  profile: profile,
                  selected: currentProfileId == profile.id,
                  onSelect: () {
                    ref.read(currentProfileIdProvider.notifier).value = profile.id;
                  },
                  onRefresh: profile.type == ProfileType.url
                      ? () => unawaited(
                          ref
                              .read(profilesActionProvider.notifier)
                              .updateProfile(profile, showLoading: true),
                        )
                      : null,
                ),
                const SizedBox(height: 11),
              ],
            ],
            const SizedBox(height: 12),
            LitePanel(
              padding: const EdgeInsets.all(15),
              color: palette.surfaceRaised,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.sync_rounded, size: 18, color: palette.muted),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      liteCopy(
                        context,
                        'Pull down to refresh all remote subscriptions. Profile updates use the existing core and keep the current connection lifecycle.',
                        '下拉可更新所有远程订阅；更新沿用现有核心逻辑，不另建连接生命周期。',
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
      ),
    );
  }
}

class _LiteProfileCard extends StatelessWidget {
  const _LiteProfileCard({
    required this.profile,
    required this.selected,
    required this.onSelect,
    required this.onRefresh,
  });

  final Profile profile;
  final bool selected;
  final VoidCallback onSelect;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final info = profile.subscriptionInfo;
    final usedBytes = info == null ? 0 : info.upload + info.download;
    final totalBytes = info?.total ?? 0;
    final usage = info?.usage;
    final expiry = info?.expireDate;
    final title = profile.label.isNotEmpty
        ? profile.label
        : liteCopy(context, 'Unnamed profile', '未命名配置');
    final typeLabel = profile.type == ProfileType.url
        ? liteCopy(context, 'REMOTE SUBSCRIPTION', '远程订阅')
        : liteCopy(context, 'LOCAL PROFILE', '本地配置');
    final expiryLabel = expiry == null
        ? liteCopy(context, 'No expiry data', '暂无到期信息')
        : '${liteCopy(context, 'Expires', '到期')} ${MaterialLocalizations.of(context).formatMediumDate(expiry)}';

    return LitePanel(
      padding: EdgeInsets.zero,
      color: selected ? palette.accentSoft : palette.surface,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onSelect,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: selected ? palette.surface : palette.surfaceRaised,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(
                        selected ? Icons.cloud_done_rounded : Icons.cloud_sync_rounded,
                        color: selected ? palette.accentInk : palette.text,
                        size: 21,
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
                          const SizedBox(height: 4),
                          Text(
                            typeLabel,
                            style: TextStyle(
                              color: palette.muted,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: .8,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (selected)
                      LiteStatusPill(
                        label: liteCopy(context, 'ACTIVE', '当前'),
                        color: palette.accentInk,
                        icon: Icons.check_rounded,
                      ),
                    if (onRefresh != null)
                      IconButton(
                        tooltip: liteCopy(context, 'Refresh subscription', '更新订阅'),
                        onPressed: onRefresh,
                        icon: Icon(Icons.refresh_rounded, color: palette.muted),
                      ),
                  ],
                ),
                if (info != null && totalBytes > 0) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${liteFormatBytes(usedBytes)}  /  ${liteFormatBytes(totalBytes)}',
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
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(7),
                    child: LinearProgressIndicator(
                      value: usage,
                      minHeight: 6,
                      backgroundColor: palette.surfaceRaised,
                      color: (usage ?? 0) >= .9 ? palette.warning : palette.accent,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.schedule_rounded, size: 14, color: palette.muted),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        expiryLabel,
                        style: TextStyle(color: palette.muted, fontSize: 11),
                      ),
                    ),
                    if (profile.lastUpdateDate != null)
                      Text(
                        '${liteCopy(context, 'Updated', '更新于')} ${MaterialLocalizations.of(context).formatShortDate(profile.lastUpdateDate!)}',
                        style: TextStyle(color: palette.muted, fontSize: 10),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
