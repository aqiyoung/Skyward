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
    final profiles = ref.watch(profilesProvider);
    final currentProfileId = ref.watch(currentProfileIdProvider);
    final loading = ref.watch(loadingProvider(LoadingTag.profiles));
    final updatingKeys = ref.watch(updatingKeysProvider);
    final updatingProfiles = profiles.any(
      (profile) => updatingKeys.contains(profile.updatingKey),
    );
    final refreshing = loading || updatingProfiles;
    final current = profiles.getProfile(currentProfileId);

    void selectProfile(Profile profile) {
      ref.read(currentProfileIdProvider.notifier).value = profile.id;
    }

    void updateProfile(Profile profile) {
      if (profile.type != ProfileType.url) return;
      unawaited(
        ref
            .read(profilesActionProvider.notifier)
            .updateProfile(profile, showLoading: true),
      );
    }

    return ColoredBox(
      color: LitePalette.of(context).page,
      child: SafeArea(
        child: RefreshIndicator(
          onRefresh: () =>
              ref.read(profilesActionProvider.notifier).updateProfiles(),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: IconButton(
                  tooltip: liteCopy(context, 'Back', '返回'),
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: Icon(
                    Icons.arrow_back_rounded,
                    color: LitePalette.of(context).text,
                  ),
                ),
              ),
              LitePageHeading(
                eyebrow: liteCopy(context, 'PROFILES  /  DATA', '配置  /  流量'),
                title: liteCopy(context, 'Subscriptions', '订阅与配置'),
                subtitle: liteCopy(
                  context,
                  'See the active route, quota, and every profile in one place.',
                  '查看当前线路、流量配额，并管理所有配置。',
                ),
              ),
              if (current != null) ...[
                _LiteCurrentSubscriptionCard(
                  profile: current,
                  onUpdate: current.type == ProfileType.url
                      ? () => updateProfile(current)
                      : null,
                  updating: updatingKeys.contains(current.updatingKey),
                ),
                const SizedBox(height: 22),
                LiteSectionTitle(
                  title: liteCopy(context, 'Profiles', '配置列表'),
                  actionLabel: refreshing
                      ? null
                      : liteCopy(context, 'Refresh all', '立即更新'),
                  onAction: refreshing
                      ? null
                      : () => ref
                            .read(profilesActionProvider.notifier)
                            .updateProfiles(),
                ),
                _LiteProfileList(
                  profiles: profiles,
                  currentProfileId: currentProfileId,
                  onSelect: selectProfile,
                  onUpdate: updateProfile,
                  updatingKeys: updatingKeys,
                ),
              ] else if (profiles.isNotEmpty) ...[
                LitePanel(
                  child: Text(
                    liteCopy(
                      context,
                      'Choose a profile below to make it active.',
                      '请从下方选择一项配置并设为当前线路。',
                    ),
                    style: TextStyle(
                      color: LitePalette.of(context).muted,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                LiteSectionTitle(
                  title: liteCopy(context, 'Profiles', '配置列表'),
                  actionLabel: refreshing
                      ? null
                      : liteCopy(context, 'Refresh all', '立即更新'),
                  onAction: refreshing
                      ? null
                      : () => ref
                            .read(profilesActionProvider.notifier)
                            .updateProfiles(),
                ),
                _LiteProfileList(
                  profiles: profiles,
                  currentProfileId: currentProfileId,
                  onSelect: selectProfile,
                  onUpdate: updateProfile,
                  updatingKeys: updatingKeys,
                ),
              ] else
                _LiteEmptyProfiles(onAdd: () => showAddProfilePage(context)),
              const SizedBox(height: 18),
              _LiteActions(
                onAdd: () => showAddProfilePage(context),
                onUpdate: profiles.isEmpty || refreshing
                    ? null
                    : () => ref
                          .read(profilesActionProvider.notifier)
                          .updateProfiles(),
                updating: refreshing,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LiteCurrentSubscriptionCard extends StatelessWidget {
  const _LiteCurrentSubscriptionCard({
    required this.profile,
    required this.onUpdate,
    required this.updating,
  });

  final Profile profile;
  final VoidCallback? onUpdate;
  final bool updating;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final remote = profile.type == ProfileType.url;
    final info = remote ? profile.subscriptionInfo : null;
    final usage = info?.usage;
    final title = profile.label.isNotEmpty
        ? profile.label
        : liteCopy(context, 'Unnamed profile', '未命名配置');
    final expiry = info?.expireDate;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ExpansionTile(
        initiallyExpanded: false,
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(top: 18, bottom: 8),
        backgroundColor: Colors.transparent,
        collapsedBackgroundColor: Colors.transparent,
        shape: const Border(),
        collapsedShape: const Border(),
        iconColor: palette.muted,
        collapsedIconColor: palette.muted,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    liteCopy(context, 'CURRENT SUBSCRIPTION', '当前订阅'),
                    style: TextStyle(
                      color: palette.muted,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: palette.text,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -.5,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  remote ? Icons.cloud_done_rounded : Icons.folder_rounded,
                  color: palette.muted,
                  size: 14,
                ),
                const SizedBox(width: 5),
                Text(
                  remote
                      ? liteCopy(context, 'REMOTE', '远程')
                      : liteCopy(context, 'LOCAL', '本地'),
                  style: TextStyle(
                    color: palette.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (info != null && info.total > 0 && usage != null) ...[
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${liteFormatBytes(info.upload + info.download)} / ${liteFormatBytes(info.total)}',
                        style: TextStyle(
                          color: palette.text,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      '${(usage * 100).round()}%',
                      style: TextStyle(
                        color: palette.muted,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: usage,
                    minHeight: 8,
                    backgroundColor: palette.surfaceRaised,
                    color: palette.accent,
                  ),
                ),
              ],
              if (expiry != null) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      Icons.event_available_rounded,
                      size: 17,
                      color: palette.muted,
                    ),
                    const SizedBox(width: 7),
                    Text(
                      '${liteCopy(context, 'Valid until', '有效期至')} ${MaterialLocalizations.of(context).formatMediumDate(expiry)}',
                      style: TextStyle(color: palette.muted, fontSize: 12),
                    ),
                  ],
                ),
              ],
              if (onUpdate != null) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        updating
                            ? liteCopy(
                                context,
                                'Updating subscription…',
                                '正在更新订阅…',
                              )
                            : liteCopy(context, 'Remote subscription', '远程订阅'),
                        style: TextStyle(color: palette.muted, fontSize: 11),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: updating ? null : onUpdate,
                      icon: updating
                          ? const SizedBox(
                              width: 15,
                              height: 15,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.refresh_rounded, size: 17),
                      label: Text(liteCopy(context, 'Update now', '立即更新')),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _LiteProfileList extends StatelessWidget {
  const _LiteProfileList({
    required this.profiles,
    required this.currentProfileId,
    required this.onSelect,
    required this.onUpdate,
    required this.updatingKeys,
  });

  final List<Profile> profiles;
  final int? currentProfileId;
  final ValueChanged<Profile> onSelect;
  final ValueChanged<Profile> onUpdate;
  final Set<String> updatingKeys;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return LitePanel(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (var index = 0; index < profiles.length; index++) ...[
            _LiteProfileRow(
              profile: profiles[index],
              selected: profiles[index].id == currentProfileId,
              updating: updatingKeys.contains(profiles[index].updatingKey),
              onTap: () => onSelect(profiles[index]),
              onUpdate: profiles[index].type == ProfileType.url
                  ? () => onUpdate(profiles[index])
                  : null,
            ),
            if (index < profiles.length - 1)
              Divider(
                height: 1,
                indent: 18,
                endIndent: 18,
                color: palette.border,
              ),
          ],
        ],
      ),
    );
  }
}

class _LiteProfileRow extends StatelessWidget {
  const _LiteProfileRow({
    required this.profile,
    required this.selected,
    required this.updating,
    required this.onTap,
    required this.onUpdate,
  });

  final Profile profile;
  final bool selected;
  final bool updating;
  final VoidCallback onTap;
  final VoidCallback? onUpdate;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final title = profile.label.isNotEmpty
        ? profile.label
        : liteCopy(context, 'Unnamed profile', '未命名配置');
    final subtitle = profile.type == ProfileType.url
        ? (profile.autoUpdate
              ? liteCopy(context, 'Auto update', '自动更新')
              : liteCopy(context, 'Manual update', '手动更新'))
        : liteCopy(context, 'Local profile', '本地配置');

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 12, 16),
          child: Row(
            children: [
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
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        if (selected) ...[
                          Icon(
                            Icons.check_circle_rounded,
                            size: 14,
                            color: palette.accent,
                          ),
                          const SizedBox(width: 5),
                        ],
                        Text(
                          subtitle,
                          style: TextStyle(color: palette.muted, fontSize: 11),
                        ),
                        if (updating) ...[
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 1.8,
                              color: palette.accent,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              if (onUpdate != null)
                IconButton(
                  tooltip: liteCopy(context, 'Update subscription', '更新订阅'),
                  onPressed: updating ? null : onUpdate,
                  icon: Icon(
                    Icons.refresh_rounded,
                    color: palette.muted,
                    size: 20,
                  ),
                ),
              Icon(Icons.chevron_right_rounded, color: palette.muted, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

class _LiteActions extends StatelessWidget {
  const _LiteActions({
    required this.onAdd,
    required this.onUpdate,
    required this.updating,
  });

  final VoidCallback onAdd;
  final VoidCallback? onUpdate;
  final bool updating;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add_rounded),
            label: Text(liteCopy(context, 'Add subscription', '添加订阅')),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onUpdate,
            icon: updating
                ? const SizedBox(
                    width: 17,
                    height: 17,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync_rounded),
            label: Text(
              updating
                  ? liteCopy(context, 'Updating…', '更新中…')
                  : liteCopy(context, 'Update now', '立即更新'),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: palette.accentInk,
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LiteEmptyProfiles extends StatelessWidget {
  const _LiteEmptyProfiles({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return LitePanel(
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
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            liteCopy(
              context,
              'Add a subscription or import a local profile to get started.',
              '添加订阅或导入本地配置后即可开始使用。',
            ),
            style: TextStyle(color: palette.muted, height: 1.4),
          ),
          const SizedBox(height: 17),
          FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add_rounded),
            label: Text(liteCopy(context, 'Add a profile', '添加配置')),
          ),
        ],
      ),
    );
  }
}
