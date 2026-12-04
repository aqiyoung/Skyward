import 'dart:async';
import 'dart:io';

import 'package:skyward/common/common.dart';
import 'package:skyward/common/dav_client.dart';
import 'package:skyward/common/migration.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/features/form/form.dart';
import 'package:skyward/l10n/l10n.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/action.dart';
import 'package:skyward/providers/app.dart';
import 'package:skyward/providers/config.dart';
import 'package:skyward/state.dart';
import 'package:skyward/ui/icons/icons.dart';
import 'package:skyward/views/page_large_title.dart';
import 'package:skyward/ui/ui.dart';
import 'package:skyward/widgets/config_item.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' hide context;

/// A data backup center, not two buttons.
///
/// The page reads top to bottom: what exists (overview), where a second copy
/// can live (WebDAV), what this device can do (local), what has been made
/// (history), and how an archive is applied (restore strategy). Every action
/// in the history works on a real archive: [BackupRecord.path] is a private
/// copy made when the record was written, so restore, export and upload are
/// not placeholders.
class BackupAndRestore extends ConsumerStatefulWidget {
  const BackupAndRestore({super.key, this.connection});

  /// The reachability probe, owned by the page unless a test hands one in: it
  /// pings the bound server on open, and a widget test has no server to answer.
  final DAVConnectionController? connection;

  @override
  ConsumerState<BackupAndRestore> createState() => _BackupAndRestoreState();
}

class _BackupAndRestoreState extends ConsumerState<BackupAndRestore> {
  static const _archiveDir = 'backups';

  late final DAVConnectionController _davConnection;
  late final bool _ownsConnection;
  List<BackupRecord> _history = const [];

  Future<void> _reloadHistory() async {
    final history = await loadBackupHistory();
    if (!mounted) return;
    setState(() => _history = history);
  }

  @override
  void initState() {
    super.initState();
    _davConnection = widget.connection ?? DAVConnectionController();
    _ownsConnection = widget.connection == null;
    // The indicator is the only place the page reports reachability, so it has
    // to follow the binding as edits land, not just at first build.
    ref.listenManual(davSettingProvider, (_, _) {
      _updateDAVClient();
    }, fireImmediately: true);
    unawaited(_reloadHistory());
  }

  void _updateDAVClient() {
    unawaited(_davConnection.update(ref.read(davSettingProvider)));
  }

  @override
  void dispose() {
    if (_ownsConnection) {
      _davConnection.dispose();
    }
    super.dispose();
  }

  Future<void> _showAddWebDAV(DAVProps? dav) async {
    await showFormSheet<void>(
      context: context,
      builder: (_) => WebDAVForm(dav: dav?.copyWith()),
    );
  }

  Future<void> _run({
    required String title,
    required String successMessage,
    required Future<bool> Function() task,
  }) async {
    final res = await globalState.loadingRun<bool>(
      task,
      tag: LoadingTag.backup_restore,
      title: title,
    );
    if (res != true || !mounted) return;
    unawaited(
      dialogs.showAlert(
        title: title,
        message: TextSpan(text: successMessage),
      ),
    );
  }

  /// Creates the archive once and keeps a private copy for the history. The
  /// task's temporary work directory is removed after [deliver], which is why
  /// the copy has to happen inside the delivery callback.
  Future<void> _backup(
    BackupDelivery deliver, {
    required String name,
    required String location,
  }) async {
    final l = context.appLocalizations;
    await _run(
      title: l.backup,
      successMessage: l.backupSuccess,
      task: () async {
        final id = DateTime.now().microsecondsSinceEpoch.toString();
        int? size;
        String? savedPath;
        final ok = await ref.read(backupActionProvider.notifier).backup((
          archivePath,
        ) async {
          final archive = File(archivePath);
          if (!await archive.exists()) return false;
          size = await archive.length();
          final dir = Directory(join(await appPath.homeDirPath, _archiveDir));
          await dir.create(recursive: true);
          savedPath = join(dir.path, '$id.zip');
          await archive.copy(savedPath!);
          return deliver(archivePath);
        });
        if (ok && size != null && savedPath != null) {
          await addBackupRecord(
            BackupRecord(
              id: id,
              name: name,
              createdAt: DateTime.now(),
              size: size!,
              type: location,
              version: Migration.currentVersion,
              path: savedPath,
            ),
          );
          await _reloadHistory();
        } else if (savedPath != null) {
          // A failed upload must not leave an orphaned private copy behind.
          await File(savedPath!).safeDelete();
        }
        return ok;
      },
    );
  }

  Future<void> _restore(RestoreOption option, BackupFetch fetch) {
    final l = context.appLocalizations;
    return _run(
      title: l.restore,
      successMessage: l.restoreSuccess,
      task: () =>
          ref.read(backupActionProvider.notifier).restore(option, fetch),
    );
  }

  Future<RestoreOption?> _pickRestoreOption() {
    return dialogs.showCommonDialog<RestoreOption>(
      child: const RestoreOptionsDialog(),
    );
  }

  /// Restoring overwrites live data. Ask once, in plain language, before the
  /// strategy sheet and the file picker appear.
  Future<bool> _confirmRestore() async {
    final l = context.appLocalizations;
    final ok = await dialogs.showMessage(
      title: l.restoreConfirmTitle,
      message: TextSpan(text: l.restoreConfirmDesc),
      confirmText: l.restore,
      destructive: true,
    );
    return ok == true;
  }

  Future<void> _backupOnWebDAV() async {
    final l = context.appLocalizations;
    final client = _davConnection.client;
    if (client == null) return;
    await _backup(
      (archivePath) async {
        await client.upload(archivePath);
        return true;
      },
      name: ref.read(davSettingProvider)?.fileName ?? defaultDavFileName,
      location: l.remote,
    );
  }

  Future<void> _restoreOnWebDAV() async {
    final client = _davConnection.client;
    if (client == null) return;
    if (!await _confirmRestore() || !mounted) return;
    final option = await _pickRestoreOption();
    if (option == null || !mounted) return;
    await _restore(option, (downloadPath) async {
      await client.download(downloadPath);
      return downloadPath;
    });
  }

  Future<void> _backupOnLocal() async {
    final l = context.appLocalizations;
    await _backup(
      (archivePath) async {
        final savedPath = await picker.saveFileWithPath(
          getBackupFileName(),
          archivePath,
        );
        return savedPath != null;
      },
      name: getBackupFileName(),
      location: l.local,
    );
  }

  Future<void> _restoreOnLocal() async {
    if (!await _confirmRestore() || !mounted) return;
    final option = await _pickRestoreOption();
    if (option == null || !mounted) return;
    final file = await picker.pickerFile();
    final path = file?.path;
    if (path == null || !mounted) return;
    await _restore(option, (_) async => path);
  }

  Future<void> _showCreateBackup({required bool webdav}) async {
    await showFormSheet<void>(
      context: context,
      builder: (_) => BackupConfirmSheet(
        onStart: webdav
            ? () => unawaited(_backupOnWebDAV())
            : () => unawaited(_backupOnLocal()),
      ),
    );
  }

  Future<void> _showRecord(BackupRecord record) async {
    final l = context.appLocalizations;
    final action = await dialogs.showCommonDialog<_RecordAction>(
      child: Builder(
        builder: (context) => CommonDialog(
          title: record.name,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          destructive: true,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, _RecordAction.upload),
              child: Text(l.exportOrUpload),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, _RecordAction.restore),
              child: Text(l.restoreBackup),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, _RecordAction.delete),
              child: Text(l.delete),
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (record.path == null)
                Text(
                  l.recordOnlyMetadata,
                  style: AppTextStyle.caption1
                      .of(context)
                      .copyWith(color: context.colorScheme.onSurfaceVariant),
                ),
            ],
          ),
        ),
      ),
    );
    if (action == null || !mounted) return;
    switch (action) {
      case _RecordAction.upload:
        await _exportRecord(record);
      case _RecordAction.restore:
        await _restoreRecord(record);
      case _RecordAction.delete:
        await _deleteRecord(record);
    }
  }

  bool _archiveExists(BackupRecord record) {
    final path = record.path;
    return path != null && File(path).existsSync();
  }

  Future<void> _restoreRecord(BackupRecord record) async {
    final l = context.appLocalizations;
    if (!_archiveExists(record)) {
      final ok = await dialogs.showMessage(
        title: l.restoreBackup,
        message: TextSpan(text: l.recordOnlyMetadata),
      );
      if (ok != true || !mounted) return;
      await _restoreOnLocal();
      return;
    }
    if (!await _confirmRestore() || !mounted) return;
    final option = await _pickRestoreOption();
    if (option == null || !mounted) return;
    await _restore(option, (_) async => record.path!);
  }

  Future<void> _exportRecord(BackupRecord record) async {
    final l = context.appLocalizations;
    if (!_archiveExists(record)) {
      await dialogs.showAlert(
        title: l.exportOrUpload,
        message: TextSpan(text: l.recordOnlyMetadata),
      );
      return;
    }
    final client = _davConnection.client;
    if (client != null) {
      await _run(
        title: l.exportOrUpload,
        successMessage: l.backupSuccess,
        task: () async {
          await client.upload(record.path!);
          return true;
        },
      );
      return;
    }
    await picker.saveFileWithPath(record.name, record.path!);
  }

  Future<void> _deleteRecord(BackupRecord record) async {
    final l = context.appLocalizations;
    final ok = await dialogs.showMessage(
      title: record.name,
      message: TextSpan(text: l.deleteBackupConfirm),
      confirmText: l.delete,
      destructive: true,
    );
    if (ok != true || !mounted) return;
    final path = record.path;
    if (path != null) await File(path).safeDelete();
    await removeBackupRecord(record.id);
    await _reloadHistory();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final dav = ref.watch(davSettingProvider);
    final isLoading = ref.watch(loadingProvider(LoadingTag.backup_restore));
    final statusBarTop = MediaQuery.paddingOf(context).top;
    return CommonScaffold(
      rowSeparators: false,
      isLoading: isLoading,
      title: l.backupAndRestore,
      largeTitle: true,
      body: PageLargeTitle(
        title: l.backupAndRestore,
        statusBarTop: statusBarTop,
        subtitle: Text(
          l.manageYourData,
          style: AppTextStyle.subheadline
              .of(context)
              .copyWith(color: context.colorScheme.onSurfaceVariant),
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ).copyWith(bottom: 16 + context.bottomInset),
          children: [
            _OverviewCard(history: _history),
            const SizedBox(height: 16),
            _WebDavCard(
              dav: dav,
              connectivity: _davConnection.value,
              onBind: () => _showAddWebDAV(dav),
              onTest: _updateDAVClient,
              onUpload: () => _showCreateBackup(webdav: true),
              onBrowse: _restoreOnWebDAV,
              onUnbind: () async {
                final bound = dav;
                if (bound == null) return;
                final ok = await dialogs.showMessage(
                  title: l.unbind,
                  message: TextSpan(text: '${bound.user} · ${bound.uri}'),
                  confirmText: l.unbind,
                  destructive: true,
                );
                if (ok != true || !mounted) return;
                ref.read(davSettingProvider.notifier).update((_) => null);
                await _reloadHistory();
              },
            ),
            const SizedBox(height: 16),
            _LocalCard(
              onBackup: () => _showCreateBackup(webdav: false),
              onRestore: _restoreOnLocal,
            ),
            const SizedBox(height: 16),
            _HistoryCard(
              history: _history,
              onOpen: _showRecord,
              onDelete: _deleteRecord,
            ),
            const SizedBox(height: 16),
            generateSection(
              title: l.restoreSettings,
              items: [
                ConfigOptionsItem<RestoreStrategy>(
                  title: (l) => l.restoreStrategy,
                  options: RestoreStrategy.values,
                  textBuilder: (strategy) => strategy.label,
                  selector: appSettingProvider.select(
                    (state) => state.restoreStrategy,
                  ),
                  onChanged: (ref, value) => ref
                      .read(appSettingProvider.notifier)
                      .update(
                        (state) => state.copyWith(restoreStrategy: value),
                      ),
                ),
                // The archive task always collects every category; there is
                // no partial-scope setting in this version. Show the fixed
                // scope as a read-only row rather than a fake switch.
                ListItem(
                  leading: const IconWell(AppGlyphs.resources),
                  title: Text(l.backupScopeCurrent),
                  subtitle: Text(l.backupScopeAllDesc),
                  trailing: Text(
                    l.backupScopeAll,
                    style: AppTextStyle.caption1
                        .of(context)
                        .copyWith(color: context.colorScheme.onSurfaceVariant),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

String _formatBackupTime(DateTime time) =>
    '${time.year}-${time.month.toString().padLeft(2, '0')}-'
    '${time.day.toString().padLeft(2, '0')} '
    '${time.hour.toString().padLeft(2, '0')}:'
    '${time.minute.toString().padLeft(2, '0')}';

/// Compact stamp for the overview figure, which only has a third of the card
/// width. The full timestamp is kept in the history rows.
String _formatOverviewTime(DateTime time) =>
    '${time.month.toString().padLeft(2, '0')}-'
    '${time.day.toString().padLeft(2, '0')}';

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.history});

  final List<BackupRecord> history;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final colorScheme = context.colorScheme;
    final latest = history.isEmpty ? null : history.first;
    final total = history.fold<int>(0, (sum, item) => sum + item.size);
    // One card, not a card inside a card: the extra inset surface only added
    // a second edge to read. The three figures are separated by rules instead.
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: SurfaceLevel.card.colorOf(colorScheme),
        shape: AppShape.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const IconWell(AppGlyphs.resources),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.dataBackupCenter,
                      style: AppTextStyle.headline.of(context),
                    ),
                    Text(
                      l.manageYourData,
                      style: AppTextStyle.caption1
                          .of(context)
                          .copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: ShapeDecoration(
                  color: const Color(0xFF16A34A).withValues(alpha: 0.12),
                  shape: AppShape.full,
                ),
                child: Text(
                  l.localStorage,
                  style: AppTextStyle.caption2
                      .of(context)
                      .copyWith(color: const Color(0xFF16A34A)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Divider(height: 1, color: colorScheme.outlineVariant),
          ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Stat(value: '${history.length}', label: l.backupCount),
                _StatRule(color: colorScheme.outlineVariant),
                _Stat(
                  value: latest == null
                      ? '--'
                      : _formatOverviewTime(latest.createdAt),
                  label: l.recentBackup,
                ),
                _StatRule(color: colorScheme.outlineVariant),
                _Stat(
                  value: total == 0 ? '--' : total.traffic.show,
                  label: l.backupSize,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A hairline between two figures, so each column reads as its own cell
/// instead of three numbers floating in one box.
class _StatRule extends StatelessWidget {
  const _StatRule({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => VerticalDivider(
    width: 1,
    thickness: 1,
    indent: 2,
    endIndent: 2,
    color: color,
  );
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    // One size for all three figures. Scaling each value to fit made the
    // count render large and the timestamp render small, so the row looked
    // like three different type sizes by accident.
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyle.title2.of(context),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyle.caption2
                  .of(context)
                  .copyWith(color: context.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

/// WebDAV has four real states: not bound, probing, connected and failed.
/// The old page collapsed "failed" into "not bound", so a broken server
/// looked the same as never having configured one.
class _WebDavCard extends StatelessWidget {
  const _WebDavCard({
    required this.dav,
    required this.connectivity,
    required this.onBind,
    required this.onTest,
    required this.onUpload,
    required this.onBrowse,
    required this.onUnbind,
  });

  final DAVProps? dav;
  final bool? connectivity;
  final VoidCallback onBind;
  final VoidCallback onTest;
  final VoidCallback onUpload;
  final VoidCallback onBrowse;
  final VoidCallback onUnbind;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final colorScheme = context.colorScheme;
    final bound = dav != null;
    final probing = bound && connectivity == null;
    final ok = bound && connectivity == true;
    final failed = bound && connectivity == false;

    final (String label, Color color) = switch ((bound, connectivity)) {
      (false, _) => (l.webdavNotBound, colorScheme.onSurfaceVariant),
      (true, null) => (l.connecting, colorScheme.onSurfaceVariant),
      (true, true) => (l.connected, const Color(0xFF16A34A)),
      (true, false) => (l.webdavConnectFailed, colorScheme.destructive),
    };

    // A Material ancestor is required: ListTile paints its ink on the nearest
    // Material, and a plain DecoratedBox would swallow the splash (and trip
    // Flutter's debug assertion).
    return Material(
      color: SurfaceLevel.card.colorOf(colorScheme),
      shape: AppShape.xl,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const IconWell(AppGlyphs.cloudSync),
              const SizedBox(width: 12),
              Expanded(
                child: Text(l.remote, style: AppTextStyle.headline.of(context)),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: ShapeDecoration(
                  color: color.withValues(alpha: 0.12),
                  shape: AppShape.full,
                ),
                child: Text(
                  label,
                  style: AppTextStyle.caption2
                      .of(context)
                      .copyWith(color: color),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (!bound) ...[
            Text(
              l.webdavNotBoundDesc,
              style: AppTextStyle.subheadline
                  .of(context)
                  .copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: TonalButton(label: l.bindWebDAV, onPressed: onBind),
            ),
          ] else ...[
            ListItem(
              leading: const IconWell(AppGlyphs.cloudSync),
              title: Text(dav!.user),
              subtitle: Text(
                '${l.serverAddress}: ${_maskUri(dav!.uri)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: TonalButton(label: l.edit, onPressed: onBind),
            ),
            if (failed)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  l.webdavConnectFailedDesc,
                  style: AppTextStyle.caption1
                      .of(context)
                      .copyWith(color: colorScheme.destructive),
                ),
              )
            else if (ok)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  l.webdavBoundDescShort,
                  style: AppTextStyle.caption1
                      .of(context)
                      .copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: TonalButton(
                    label: l.testConnection,
                    onPressed: probing ? null : onTest,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TonalButton(
                    label: l.uploadBackup,
                    onPressed: probing ? null : onUpload,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TonalButton(
                    label: l.downloadRestore,
                    onPressed: probing ? null : onBrowse,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TonalButton(label: l.unbind, onPressed: onUnbind),
                ),
              ],
            ),
          ],
        ],
        ),
      ),
    );
  }
}

/// Show only scheme and host: the URI may carry a path or credentials that
/// should not sit in a screenshot or a shoulder-surfed screen.
String _maskUri(String uri) {
  final parsed = Uri.tryParse(uri);
  if (parsed == null || parsed.host.isEmpty) return uri;
  final scheme = parsed.scheme.isEmpty ? '' : '${parsed.scheme}://';
  final host = parsed.host;
  return parsed.port == 0 || parsed.port == 80 || parsed.port == 443
      ? '$scheme$host'
      : '$scheme$host:${parsed.port}';
}

class _LocalCard extends StatelessWidget {
  const _LocalCard({required this.onBackup, required this.onRestore});

  final VoidCallback onBackup;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    return Material(
      color: SurfaceLevel.card.colorOf(context.colorScheme),
      shape: AppShape.xl,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.localStorage, style: AppTextStyle.headline.of(context)),
            const SizedBox(height: 4),
            Text(
              l.localBackupDesc,
              style: AppTextStyle.subheadline
                  .of(context)
                  .copyWith(color: context.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 8),
            ListItem(
              leading: const IconWell(AppGlyphs.export),
              onTap: onBackup,
              title: Text(l.createFullBackup),
              subtitle: Text(l.createBackupDesc),
              trailing: const GlyphIcon(AppGlyphs.chevronForward, size: 18),
            ),
            Divider(
              height: 1,
              indent: 40,
              color: context.colorScheme.outlineVariant,
            ),
            ListItem(
              leading: const IconWell(AppGlyphs.importFile),
              onTap: onRestore,
              title: Text(l.restoreBackup),
              subtitle: Text(l.restoreBackupDesc),
              trailing: const GlyphIcon(AppGlyphs.chevronForward, size: 18),
            ),
          ],
        ),
      ),
    );
  }
}

enum _RecordAction { upload, restore, delete }

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({
    required this.history,
    required this.onOpen,
    required this.onDelete,
  });

  final List<BackupRecord> history;
  final ValueChanged<BackupRecord> onOpen;
  final ValueChanged<BackupRecord> onDelete;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: SurfaceLevel.card.colorOf(context.colorScheme),
        shape: AppShape.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.backupRecords,
                  style: AppTextStyle.headline.of(context),
                ),
              ),
              Text(
                l.allRecords,
                style: AppTextStyle.caption1
                    .of(context)
                    .copyWith(color: context.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (history.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28),
              decoration: ShapeDecoration(
                color: SurfaceLevel.page.colorOf(context.colorScheme),
                shape: AppShape.md,
              ),
              child: Column(
                children: [
                  const IconWell(AppGlyphs.resources),
                  const SizedBox(height: 10),
                  Text(l.noBackupRecords, style: AppTextStyle.body.of(context)),
                  const SizedBox(height: 4),
                  Text(
                    l.noBackupRecordsDesc,
                    style: AppTextStyle.caption1
                        .of(context)
                        .copyWith(color: context.colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            )
          else
            for (final record in history)
              _RecordTile(
                record: record,
                onOpen: () => onOpen(record),
                onDelete: () => onDelete(record),
              ),
        ],
      ),
    );
  }
}

class _RecordTile extends StatelessWidget {
  const _RecordTile({
    required this.record,
    required this.onOpen,
    required this.onDelete,
  });

  final BackupRecord record;
  final VoidCallback onOpen;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final colorScheme = context.colorScheme;
    // The file name is the tile title; repeating it as the first field made
    // every row read the same line twice. Metadata only lives down here.
    final fields = <(String, String)>[
      (l.backupTime, _formatBackupTime(record.createdAt)),
      (l.backupSize, record.size.traffic.show),
      (l.backupType, record.type),
      (l.dataVersion, record.version?.toString() ?? '--'),
      (l.storageLocation, record.path != null ? record.type : '--'),
    ];
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: SurfaceLevel.page.colorOf(colorScheme),
        shape: AppShape.md,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        record.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.body.of(context),
                      ),
                    ),
                    Tooltip(
                      message: l.deleteBackup,
                      child: InkWell(
                        onTap: onDelete,
                        child: const Padding(
                          padding: EdgeInsets.all(6),
                          child: GlyphIcon(AppGlyphs.delete, size: 18),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Divider(height: 1, color: colorScheme.outlineVariant),
                const SizedBox(height: 4),
                for (final (index, (label, value)) in fields.indexed) ...[
                  if (index > 0)
                    Divider(
                      height: 1,
                      indent: 84,
                      color: colorScheme.outlineVariant.withValues(
                        alpha: 0.5,
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 84,
                          child: Text(
                            label,
                            style: AppTextStyle.caption1
                                .of(context)
                                .copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            value,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.footnote.of(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The confirmation sheet behind "Create full backup". The scope list is a
/// statement of what the archive task already collects; it is not a set of
/// toggles, so nobody can uncheck a category and later wonder why a restore
/// came back incomplete.
class BackupConfirmSheet extends StatelessWidget {
  const BackupConfirmSheet({super.key, required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final scopes = <(String, String)>[
      (l.backupScopeConfig, l.backupScopeConfigDesc),
      (l.backupScopeProfiles, l.backupScopeProfilesDesc),
      (l.backupScopeSubscriptions, l.backupScopeSubscriptionsDesc),
      (l.backupScopeRules, l.backupScopeRulesDesc),
      (l.backupScopeDatabase, l.backupScopeDatabaseDesc),
      (l.backupScopeOther, l.backupScopeOtherDesc),
    ];
    return FormPage(
      title: l.createFullBackup,
      saveLabel: l.startBackup,
      onSave: () {
        Navigator.pop(context);
        onStart();
      },
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            l.backupIntent,
            style: AppTextStyle.body
                .of(context)
                .copyWith(color: context.colorScheme.onSurfaceVariant),
          ),
        ),
        for (final (title, desc) in scopes)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const GlyphIcon(
                  AppGlyphs.checkCircle,
                  size: 20,
                  color: Color(0xFF16A34A),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppTextStyle.body.of(context)),
                      const SizedBox(height: 2),
                      Text(
                        desc,
                        style: AppTextStyle.caption1
                            .of(context)
                            .copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Text(
          l.backupIntegrityNote,
          style: AppTextStyle.caption1
              .of(context)
              .copyWith(color: context.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class RestoreOptionsDialog extends StatefulWidget {
  const RestoreOptionsDialog({super.key});

  @override
  State<RestoreOptionsDialog> createState() => _RestoreOptionsDialogState();
}

class _RestoreOptionsDialogState extends State<RestoreOptionsDialog> {
  void _handleOnTab(RestoreOption? option) {
    if (option == null) return;
    Navigator.of(context).pop(option);
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return CommonDialog(
      title: appLocalizations.restore,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Wrap(
        children: [
          ListItem(
            onTap: () => _handleOnTab(RestoreOption.onlyProfiles),
            title: Text(appLocalizations.restoreOnlyConfig),
          ),
          ListItem(
            onTap: () => _handleOnTab(RestoreOption.all),
            title: Text(appLocalizations.restoreAllData),
          ),
        ],
      ),
    );
  }
}

enum _DavField { uri, user, password }

class WebDAVForm extends ConsumerStatefulWidget {
  final DAVProps? dav;

  const WebDAVForm({super.key, this.dav});

  @override
  ConsumerState<WebDAVForm> createState() => _WebDAVFormState();
}

class _WebDAVFormState extends ConsumerState<WebDAVForm> {
  late final TextEditingController _uriController;
  late final TextEditingController _userController;
  late final TextEditingController _passwordController;
  bool _attempted = false;

  @override
  void initState() {
    super.initState();
    _uriController = TextEditingController(text: widget.dav?.uri);
    _userController = TextEditingController(text: widget.dav?.user);
    _passwordController = TextEditingController(text: widget.dav?.password);
  }

  @override
  void dispose() {
    _uriController.dispose();
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  ({_DavField field, String message})? _issue(
    AppLocalizations appLocalizations,
  ) {
    final uri = _uriController.text;
    if (uri.isEmpty || !uri.isUrl) {
      return (field: _DavField.uri, message: appLocalizations.addressTip);
    }
    if (_userController.text.isEmpty) {
      return (
        field: _DavField.user,
        message: appLocalizations.emptyTip(appLocalizations.account),
      );
    }
    if (_passwordController.text.isEmpty) {
      return (
        field: _DavField.password,
        message: appLocalizations.emptyTip(appLocalizations.password),
      );
    }
    return null;
  }

  void _handleChanged(String _) {
    if (_attempted) {
      setState(() {});
    }
  }

  void _submit() {
    if (_issue(context.appLocalizations) != null) {
      setState(() {
        _attempted = true;
      });
      return;
    }
    ref
        .read(davSettingProvider.notifier)
        .update(
          (_) => DAVProps(
            uri: _uriController.text,
            user: _userController.text,
            password: _passwordController.text,
            fileName: widget.dav?.fileName ?? defaultDavFileName,
          ),
        );
    Navigator.pop(context);
  }

  void _delete() {
    ref.read(davSettingProvider.notifier).update((_) => null);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final issue = _attempted ? _issue(appLocalizations) : null;
    return FormPage(
      title: appLocalizations.webDAVConfiguration,
      onSave: _submit,
      error: issue?.message,
      children: [
        generateSection(
          footer: appLocalizations.addressHelp,
          items: [
            FormRow(
              title: appLocalizations.address,
              invalid: issue?.field == _DavField.uri,
              trailing: FormRowTextField(
                controller: _uriController,
                hintText: appLocalizations.required,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                inputFormatters: TextInputLimits.limit(TextInputLimits.uri),
                onChanged: _handleChanged,
              ),
            ),
            FormRow(
              title: appLocalizations.account,
              invalid: issue?.field == _DavField.user,
              trailing: FormRowTextField(
                controller: _userController,
                hintText: appLocalizations.required,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                inputFormatters: TextInputLimits.limit(
                  TextInputLimits.userName,
                ),
                onChanged: _handleChanged,
              ),
            ),
            FormRow(
              title: appLocalizations.password,
              invalid: issue?.field == _DavField.password,
              trailing: FormRowSecretTextField(
                controller: _passwordController,
                hintText: appLocalizations.required,
                textInputAction: TextInputAction.done,
                inputFormatters: TextInputLimits.limit(
                  TextInputLimits.password,
                ),
                onChanged: _handleChanged,
                onFieldSubmitted: (_) => _submit(),
              ),
            ),
          ],
        ),
        if (widget.dav != null)
          generateSection(
            items: [
              FormRow(
                title: appLocalizations.delete,
                titleStyle: TextStyle(color: context.colorScheme.destructive),
                onPressed: _delete,
              ),
            ],
          ),
      ],
    );
  }
}
