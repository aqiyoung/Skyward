import 'dart:async';

import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/l10n/l10n.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/state.dart';
import 'package:skyward/ui/icons/icons.dart';
import 'package:skyward/views/about.dart';
import 'package:skyward/views/appearance.dart';
import 'package:skyward/views/backup_and_restore.dart';
import 'package:skyward/views/config/diagnostics.dart';
import 'package:skyward/views/config/general.dart';
import 'package:skyward/views/hotkey.dart';
import 'package:skyward/views/page_large_title.dart';
import 'package:skyward/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'config/ad_block.dart';
import 'config/advanced.dart';
import 'config/network.dart';
import 'developer.dart';

class ToolsView extends ConsumerStatefulWidget {
  const ToolsView({
    super.key,
    this.label = PageLabel.tools,
    this.liteAndroid = false,
  });

  /// Which dock label this page was opened under. The dashboard's mobile
  /// fourth tab calls it "Mine", so the heading follows that label instead of
  /// the old "More". Desktop keeps the default. Global search now lives in
  /// its own tab, so this page no longer carries a settings-only search
  /// button in the bar.
  final PageLabel label;
  final bool liteAndroid;

  @override
  ConsumerState<ToolsView> createState() => _ToolViewState();
}

class _ToolViewState extends ConsumerState<ToolsView> {
  Widget _buildNavigationMenuItem(NavigationItem navigationItem) {
    return ListItem.open(
      leading: IconWell(navigationItem.glyph),
      title: Text(
        navigationItem.label.localizedLabel(androidLite: widget.liteAndroid),
      ),
      widget: navigationItem.builder(context),
      forceFull: navigationItem.modes.contains(NavigationItemMode.moreFull),
    );
  }

  /// Settings, as upstream groups them: everything that changes how the app
  /// behaves, in one card under one caption. The footnote explains the rows
  /// that sit inside it.
  Widget _getSettingList(bool enableDeveloperMode) {
    final appLocalizations = context.appLocalizations;
    return generateSection(
      title: appLocalizations.settings,
      items: [
        const _PreferencesItem(),
        const _NetworkItem(),
        if (system.isDesktop) const _HotkeyItem(),
        const _BackupItem(),
        const _GeneralItem(),
        const _AdvancedConfigItem(),
        const _DiagnosticsItem(),
        if (enableDeveloperMode) const _DeveloperItem(),
      ],
      footer: appLocalizations.advancedConfigDesc,
    );
  }

  Widget _getLiteSettingList() {
    return generateSection(
      title: context.appLocalizations.settings,
      items: const [
        _NetworkItem(),
        _AdBlockItem(),
        _PreferencesItem(),
        _DiagnosticsItem(),
      ],
    );
  }

  /// What the tab ends on: one way into the about page, and the build it is —
  /// the row that also asks whether a newer one exists.
  Widget _getAboutList() {
    final appLocalizations = context.appLocalizations;
    return generateSection(
      items: [
        ListItem.open(
          title: Text('${appLocalizations.about} $appName'),
          widget: const AboutView(),
        ),
        const _VersionItem(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.liteAndroid
        ? [_getLiteSettingList(), _getAboutList()]
        : [
            Consumer(
              builder: (_, ref, _) {
                final state = ref.watch(moreToolsSelectorStateProvider);
                if (state.navigationItems.isEmpty) {
                  return Container();
                }
                return generateSection(
                  leadingGap: false,
                  items: state.navigationItems.map(_buildNavigationMenuItem),
                );
              },
            ),
            _getSettingList(
              ref.watch(
                appSettingProvider.select((state) => state.developerMode),
              ),
            ),
            _getAboutList(),
          ];
    // On a phone the heading moves into the page and the bar is left empty.
    // Desktop and compact sheets keep the ordinary bar title and layout.
    final largeTitle =
        ViewScope.isMobileOf(context) && !context.isInCompactSheet;
    final statusBarTop = MediaQuery.paddingOf(context).top;
    final body = Builder(
      builder: (context) => ListView.builder(
        key: toolsStoreKey,
        itemCount: items.length,
        itemBuilder: (_, index) => items[index],
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: context.cardTopPadding,
          bottom: 20 + context.bottomInset,
        ),
      ),
    );
    return CommonScaffold(
      rowSeparators: false,
      title: widget.label.localizedLabel(androidLite: widget.liteAndroid),
      largeTitle: largeTitle,
      body: largeTitle
          ? PageLargeTitle(
              title: widget.label.localizedLabel(
                androidLite: widget.liteAndroid,
              ),
              statusBarTop: statusBarTop,
              body: body,
            )
          : body,
    );
  }
}

enum _VersionCheck { checking, latest, found, failed }

/// The build a reader is running, and the way to ask for the next one: the
/// version sits on the right where a value belongs, and the chevron after it
/// says the row does something. While a check runs -- or a found package
/// downloads -- the version is what is no longer the news, so the row carries
/// the check's own word there instead, and goes back to naming the build once
/// that word has been read.
class _VersionItem extends ConsumerStatefulWidget {
  const _VersionItem();

  @override
  ConsumerState<_VersionItem> createState() => _VersionItemState();
}

class _VersionItemState extends ConsumerState<_VersionItem> {
  /// How long a finished check keeps the right-hand side: long enough to be
  /// read once, not so long that the version stays hidden behind it.
  static const _hold = Duration(seconds: 4);

  _VersionCheck? _check;
  Timer? _holdTimer;

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  /// Puts [check] on the row. A finished check is left there for [_hold] and
  /// then gives the row back to the version; "checking" stays until it lands.
  void _show(_VersionCheck check) {
    _holdTimer?.cancel();
    if (check != _VersionCheck.checking) {
      _holdTimer = Timer(_hold, () {
        if (!mounted) return;
        setState(() => _check = null);
      });
    }
    setState(() => _check = check);
  }

  /// The check runs in place, the way it did on the about page it was moved
  /// from: no dialog, no banner over the page. A release found starts its
  /// download in the background, and the row says so for as long as it lasts.
  Future<void> _checkUpdate() async {
    // One check at a time, and none over the top of a download already
    // running: the row would go back to naming a release it is fetching.
    if (_check == _VersionCheck.checking ||
        ref.read(commonActionProvider.notifier).isDownloadingUpdate) {
      return;
    }
    _show(_VersionCheck.checking);
    final Map<String, dynamic>? release;
    try {
      release = await request.checkForUpdate();
    } catch (_) {
      if (!mounted) return;
      _show(_VersionCheck.failed);
      return;
    }
    if (!mounted) return;
    if (release == null) {
      _show(_VersionCheck.latest);
      return;
    }
    _show(_VersionCheck.found);
    unawaited(
      ref
          .read(commonActionProvider.notifier)
          .checkUpdateResultHandle(data: release, silent: true),
    );
  }

  String? _checkText(AppLocalizations appLocalizations) => switch (_check) {
    _VersionCheck.checking => appLocalizations.versionUpdateChecking,
    _VersionCheck.latest => appLocalizations.versionUpdateLatest,
    _VersionCheck.found => appLocalizations.versionUpdateFound,
    _VersionCheck.failed => appLocalizations.versionUpdateFailed,
    null => null,
  };

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    // A package on its way is not a find to announce: once the release has
    // been handed to the download, the row says what is happening instead of
    // naming the version for the minutes that takes.
    final downloading = ref.watch(loadingProvider(LoadingTag.updateDownload));
    final version = globalState.hasPackageInfo
        ? globalState.packageInfo.labeledVersion
        : null;
    final text = downloading
        ? appLocalizations.versionUpdateDownloading
        : _checkText(appLocalizations) ?? version;
    return ListItem(
      title: Text(appLocalizations.currentVersion),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (text != null) ...[
            Text(
              text,
              style: context.listSubtitleStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(width: 8),
          ],
          const GlyphIcon(AppGlyphs.chevronForward),
        ],
      ),
      onTap: _checkUpdate,
    );
  }
}

class _PreferencesItem extends StatelessWidget {
  const _PreferencesItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const IconWell(AppGlyphs.sliders),
      title: Text(context.appLocalizations.preferences),
      widget: const AppearanceView(),
    );
  }
}

class _DiagnosticsItem extends StatelessWidget {
  const _DiagnosticsItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const IconWell(AppGlyphs.status),
      title: Text(context.appLocalizations.diagnostics),
      widget: const DiagnosticsView(),
    );
  }
}

class _BackupItem extends StatelessWidget {
  const _BackupItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const IconWell(AppGlyphs.cloudSync),
      title: Text(context.appLocalizations.backupAndRestore),
      widget: const BackupAndRestore(),
    );
  }
}

class _HotkeyItem extends StatelessWidget {
  const _HotkeyItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const IconWell(AppGlyphs.keyboard),
      title: Text(context.appLocalizations.hotkeyManagement),
      widget: const HotKeyView(),
    );
  }
}

class _NetworkItem extends StatelessWidget {
  const _NetworkItem();

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return ListItem.open(
      leading: const IconWell(AppGlyphs.key),
      title: Text(appLocalizations.network),
      widget: BaseScaffold(
        rowSeparators: false,
        title: appLocalizations.network,
        body: const NetworkListView(),
      ),
    );
  }
}

class _AdBlockItem extends StatelessWidget {
  const _AdBlockItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const IconWell(AppGlyphs.filter),
      title: Text(context.appLocalizations.rulePresetAdBlock),
      widget: const AdBlockView(),
    );
  }
}

class _GeneralItem extends StatelessWidget {
  const _GeneralItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const IconWell(AppGlyphs.settings),
      title: Text(context.appLocalizations.general),
      widget: const GeneralView(),
    );
  }
}

class _AdvancedConfigItem extends StatelessWidget {
  const _AdvancedConfigItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const IconWell(AppGlyphs.wrench),
      title: Text(context.appLocalizations.advancedConfig),
      widget: const AdvancedConfigView(),
    );
  }
}

class _DeveloperItem extends StatelessWidget {
  const _DeveloperItem();

  @override
  Widget build(BuildContext context) {
    return ListItem.open(
      leading: const IconWell(AppGlyphs.cpu),
      title: Text(context.appLocalizations.developerMode),
      widget: const DeveloperView(),
    );
  }
}
