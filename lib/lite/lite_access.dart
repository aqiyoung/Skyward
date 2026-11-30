import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/lite/lite_access_selection.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/plugins/app.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/state.dart';
import 'package:skyward/widgets/widgets.dart';

class LitePerAppItem extends ConsumerWidget {
  const LitePerAppItem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.appLocalizations;
    final control = ref.watch(
      vpnSettingProvider.select((state) => state.accessControlProps),
    );
    return ListItem.open(
      title: Text(l.perApp),
      subtitle: Text(
        control.enable
            ? l.accessControlSelectedCount(control.currentList.length)
            : l.perAppDesc,
      ),
      widget: const LitePerAppView(),
    );
  }
}

class LitePerAppView extends ConsumerStatefulWidget {
  const LitePerAppView({super.key});

  @override
  ConsumerState<LitePerAppView> createState() => _LitePerAppViewState();
}

class _LitePerAppViewState extends ConsumerState<LitePerAppView> {
  late AccessControlProps _draft;
  List<Package> _packages = const [];
  String _query = '';
  bool _loading = true;
  bool _permissionGranted = true;
  bool _allowPop = false;

  @override
  void initState() {
    super.initState();
    _draft = ref.read(vpnSettingProvider).accessControlProps.copyWith();
    unawaited(_loadPackages());
  }

  bool get _hasChanges =>
      _draft != ref.read(vpnSettingProvider).accessControlProps;

  Future<void> _loadPackages() async {
    try {
      final action = ref.read(systemActionProvider.notifier);
      final packages = await action.getPackages();
      final granted =
          packages.isNotEmpty ||
          await action.isInstalledAppsPermissionGranted();
      if (!mounted) return;
      setState(() {
        _packages = packages;
        _permissionGranted = granted;
        _loading = false;
      });
    } catch (error) {
      commonPrint.log('Lite per-app packages unavailable: $error');
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _requestPermission() async {
    final l = context.appLocalizations;
    final granted = await ref
        .read(systemActionProvider.notifier)
        .requestInstalledAppsPermission();
    if (!mounted) return;
    if (!granted) {
      final result = await dialogs.showMessage(
        message: TextSpan(text: l.installedAppsPermissionDeniedMessage),
        confirmText: l.settings,
      );
      if (result == true) await app?.openAppSettings();
      return;
    }
    setState(() {
      _permissionGranted = true;
      _loading = true;
    });
    await _loadPackages();
  }

  List<Package> get _visiblePackages {
    final query = _query.trim().toLowerCase();
    final result = _packages
        .where(
          (package) =>
              (!_draft.isFilterSystemApp || !package.system) &&
              (!_draft.isFilterNonInternetApp || package.internet),
        )
        .where(
          (package) =>
              query.isEmpty ||
              package.label.toLowerCase().contains(query) ||
              package.packageName.toLowerCase().contains(query),
        )
        .toList();
    switch (_draft.sort) {
      case AccessSortType.none:
        break;
      case AccessSortType.name:
        result.sort(
          (a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()),
        );
      case AccessSortType.time:
        result.sort((a, b) => b.lastUpdateTime.compareTo(a.lastUpdateTime));
    }
    return result;
  }

  void _update(AccessControlProps Function(AccessControlProps state) update) {
    setState(() => _draft = update(_draft));
  }

  void _togglePackage(String packageName, bool value) {
    _update((state) {
      final selected = Set<String>.from(state.currentList);
      value ? selected.add(packageName) : selected.remove(packageName);
      return state.copyWithNewList(selected.toList()..sort());
    });
  }

  void _toggleAllVisible() {
    final visible = _visiblePackages.map((package) => package.packageName);
    final selected = Set<String>.from(_draft.currentList);
    if (visible.every(selected.contains)) {
      selected.removeAll(visible);
    } else {
      selected.addAll(visible);
    }
    _update((state) => state.copyWithNewList(selected.toList()..sort()));
  }

  Future<void> _intelligentSelected() async {
    if (_packages.isEmpty) return;
    final chinaPackages =
        (await globalState.loadingRun<List<String>>(() async {
          return await app?.getChinaPackageNames() ?? const [];
        }, tag: LoadingTag.access))?.toSet() ??
        <String>{};
    _update(
      (state) => liteSmartSelection(
        state: state,
        packages: _packages,
        chinaPackageNames: chinaPackages,
      ),
    );
  }

  Future<void> _exportSelection() async {
    await globalState.safeRun(() {
      Clipboard.setData(ClipboardData(text: _draft.currentList.join('\n')));
    });
  }

  Future<void> _importSelection() async {
    await globalState.safeRun(() async {
      final data = await Clipboard.getData('text/plain');
      final text = data?.text;
      if (text == null) return;
      final names =
          text
              .split('\n')
              .map((name) => name.trim())
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList()
            ..sort();
      _update((state) => state.copyWithNewList(names));
    });
  }

  void _save({bool close = false}) {
    final installed = _packages.map((package) => package.packageName).toSet();
    final cleaned = _draft.copyWithNewList(
      _draft.currentList.where(installed.contains).toList()..sort(),
    );
    ref
        .read(vpnSettingProvider.notifier)
        .update((state) => state.copyWith(accessControlProps: cleaned));
    setState(() => _draft = cleaned);
    if (close && mounted) Navigator.of(context).pop();
  }

  Future<void> _handleBack() async {
    final l = context.appLocalizations;
    final result = await dialogs.showMessage(
      title: l.tip,
      message: TextSpan(text: l.saveChanges),
    );
    if (result == null || !mounted) return;
    if (result) _save();
    setState(() => _allowPop = true);
    await Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final palette = LitePalette.of(context);
    final apps = _visiblePackages;
    final selected = _draft.currentList.toSet();
    final installedNames = apps.map((package) => package.packageName).toSet();
    final selectedCount = _draft.currentList
        .where((name) => installedNames.contains(name))
        .length;
    final permissionNeeded = _packages.isEmpty && !_permissionGranted;

    return PopScope<Object?>(
      canPop: !_hasChanges || _allowPop,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_allowPop && _hasChanges) unawaited(_handleBack());
      },
      child: LiteSubpageScaffold(
        title: l.appAccessControl,
        subtitle: liteCopy(
          context,
          'Choose which apps use the proxy tunnel.',
          '选择哪些应用使用代理隧道。',
        ),
        icon: Icons.apps_rounded,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PopupMenuButton<int>(
              tooltip: l.action,
              onSelected: (value) => switch (value) {
                0 => unawaited(_intelligentSelected()),
                1 => unawaited(_exportSelection()),
                _ => unawaited(_importSelection()),
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 0, child: Text(l.intelligentSelected)),
                PopupMenuItem(value: 1, child: Text(l.clipboardExport)),
                PopupMenuItem(value: 2, child: Text(l.clipboardImport)),
              ],
              icon: const Icon(Icons.more_horiz_rounded),
            ),
            if (_hasChanges)
              IconButton(
                tooltip: l.save,
                onPressed: _save,
                color: palette.accentInk,
                icon: const Icon(Icons.check_rounded),
              ),
          ],
        ),
        body: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
                    child: LiteGlassSection(
                      title: l.accessControl,
                      subtitle: liteCopy(
                        context,
                        'Select a whitelist or blacklist and keep app rules in sync.',
                        '选择白名单或黑名单模式，并同步应用规则。',
                      ),
                      child: generateGroup([
                        ListItem.toggle(
                          title: Text(l.accessControl),
                          value: _draft.enable,
                          onChanged: (value) =>
                              _update((state) => state.copyWith(enable: value)),
                        ),
                        ListItem<AccessControlMode>.options(
                          title: Text(l.mode),
                          options: AccessControlMode.values,
                          value: _draft.mode,
                          textBuilder: (mode) => switch (mode) {
                            AccessControlMode.acceptSelected => l.whitelistMode,
                            AccessControlMode.rejectSelected => l.blacklistMode,
                          },
                          onChanged: (mode) =>
                              _update((state) => state.copyWith(mode: mode)),
                        ),
                        ListItem<AccessSortType>.options(
                          title: Text(l.sort),
                          options: AccessSortType.values,
                          value: _draft.sort,
                          textBuilder: (sort) => switch (sort) {
                            AccessSortType.none => l.defaultText,
                            AccessSortType.name => l.name,
                            AccessSortType.time => l.time,
                          },
                          onChanged: (sort) =>
                              _update((state) => state.copyWith(sort: sort)),
                        ),
                        ListItem.toggle(
                          title: Text(l.systemApp),
                          value: !_draft.isFilterSystemApp,
                          onChanged: (value) => _update(
                            (state) =>
                                state.copyWith(isFilterSystemApp: !value),
                          ),
                        ),
                        ListItem.toggle(
                          title: Text(l.noNetworkApp),
                          value: !_draft.isFilterNonInternetApp,
                          onChanged: (value) => _update(
                            (state) =>
                                state.copyWith(isFilterNonInternetApp: !value),
                          ),
                        ),
                      ]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                    child: LitePanel(
                      padding: const EdgeInsets.fromLTRB(13, 4, 13, 4),
                      radius: 18,
                      child: Row(
                        children: [
                          Icon(
                            Icons.search_rounded,
                            color: palette.muted,
                            size: 20,
                          ),
                          const SizedBox(width: 9),
                          Expanded(
                            child: TextField(
                              onChanged: (value) =>
                                  setState(() => _query = value),
                              style: TextStyle(
                                color: palette.text,
                                fontSize: 13,
                              ),
                              decoration: InputDecoration(
                                hintText: l.search,
                                hintStyle: TextStyle(color: palette.muted),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                          Text(
                            l.accessControlSelectedCount(selectedCount),
                            style: TextStyle(
                              color: palette.accentInk,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 35,
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      scrollDirection: Axis.horizontal,
                      children: [
                        ActionChip(
                          avatar: const Icon(Icons.checklist_rounded, size: 15),
                          label: Text(
                            apps.isNotEmpty &&
                                    apps.every(
                                      (package) => selected.contains(
                                        package.packageName,
                                      ),
                                    )
                                ? l.cancelSelectAll
                                : l.selectAll,
                          ),
                          onPressed: _draft.enable ? _toggleAllVisible : null,
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                        const SizedBox(width: 7),
                        ActionChip(
                          avatar: const Icon(
                            Icons.auto_awesome_rounded,
                            size: 15,
                          ),
                          label: Text(l.intelligentSelected),
                          onPressed: _intelligentSelected,
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                      ],
                    ),
                  ),
                  if (permissionNeeded)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                      child: LitePanel(
                        padding: const EdgeInsets.fromLTRB(14, 11, 10, 11),
                        radius: 18,
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              color: palette.warning,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                l.installedAppsPermissionRequired,
                                style: TextStyle(
                                  color: palette.text,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: _requestPermission,
                              child: Text(l.authorize),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (_loading)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: CircularProgressIndicator()),
              )
            else if (apps.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text(l.noData, style: TextStyle(color: palette.muted)),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    if (index.isOdd) return const SizedBox(height: 6);
                    final package = apps[index ~/ 2];
                    final checked = selected.contains(package.packageName);
                    return LitePanel(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      radius: 18,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: _draft.enable
                            ? () =>
                                  _togglePackage(package.packageName, !checked)
                            : null,
                        child: Row(
                          children: [
                            PackageIcon(
                              packageName: package.packageName,
                              size: 40,
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    package.label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: palette.text,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    package.packageName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: palette.muted,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Checkbox.adaptive(
                              value: checked,
                              onChanged: _draft.enable
                                  ? (value) => _togglePackage(
                                      package.packageName,
                                      value ?? false,
                                    )
                                  : null,
                              activeColor: palette.accent,
                            ),
                          ],
                        ),
                      ),
                    );
                  }, childCount: apps.length * 2 - 1),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
