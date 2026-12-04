import 'dart:async';
import 'dart:io';

import 'package:skyward/common/common.dart';
import 'package:skyward/common/dav_client.dart';
import 'package:skyward/common/migration.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/features/form/form.dart';
import 'package:skyward/l10n/l10n.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/plugins/backup_file.dart';
import 'package:skyward/providers/action.dart';
import 'package:skyward/providers/app.dart';
import 'package:skyward/providers/config.dart';
import 'package:skyward/state.dart';
import 'package:skyward/ui/icons/icons.dart';
import 'package:skyward/ui/ui.dart';
import 'package:skyward/views/page_large_title.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' hide context;

/// A data backup centre: one primary action, one secondary, then what exists.
///
/// The page reads top to bottom as "do the thing, then see what you have":
/// the backup and restore actions sit at the top where a thumb reaches them,
/// the status card collapses to a single line while nothing has been backed
/// up, and the settings that change how a restore behaves live below the
/// remote card rather than at the very foot.
///
/// Every action in the history works on a real archive: [BackupRecord.path]
/// points at a copy made when the record was written, so restore, export and
/// upload are not placeholders.
class BackupAndRestore extends ConsumerStatefulWidget {
  const BackupAndRestore({super.key, this.connection});

  /// The reachability probe, owned by the page unless a test hands one in: it
  /// pings the bound server on open, and a widget test has no server to answer.
  final DAVConnectionController? connection;

  @override
  ConsumerState<BackupAndRestore> createState() => _BackupAndRestoreState();
}

/// Where a backup is delivered. The destination is chosen once, beside the
/// action, instead of being split across two cards that repeat the same pair
/// of buttons.
enum _Destination { local, webdav }

class _BackupAndRestoreState extends ConsumerState<BackupAndRestore> {
  static const _archiveDir = 'backups';

  late final DAVConnectionController _davConnection;
  late final bool _ownsConnection;
  List<BackupRecord> _history = const [];
  _Destination _destination = _Destination.local;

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

  /// Creates the archive once and keeps a copy in the shared Downloads folder
  /// for the history. The task's temporary work directory is removed after
  /// [deliver], which is why the copy has to happen inside the delivery
  /// callback.
  ///
  /// The copy goes to `Download/Skyward` rather than the app's own data
  /// directory: the latter is removed on uninstall, and a backup that dies
  /// with the app is not a backup. On platforms without MediaStore the
  /// archive stays a plain file in the data directory, as before.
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
          final store = backupFileStore;
          if (store != null) {
            savedPath = await store.write(
              sourcePath: archivePath,
              fileName: '$id.zip',
            );
            if (savedPath == null) return false;
          } else {
            final dir = Directory(join(await appPath.homeDirPath, _archiveDir));
            await dir.create(recursive: true);
            savedPath = join(dir.path, '$id.zip');
            await archive.copy(savedPath!);
          }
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
          // A failed upload must not leave an orphaned copy behind.
          await _discardArchive(savedPath!);
        }
        return ok;
      },
    );
  }

  /// Removes the archive a record points at, whichever kind of location it
  /// lives in.
  Future<void> _discardArchive(String path) async {
    if (BackupFileStore.isContentUri(path)) {
      await backupFileStore?.delete(path);
      return;
    }
    await File(path).safeDelete();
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

  /// Restoring rewrites live data. Ask once, with the scope spelled out,
  /// before the strategy sheet and the file picker appear.
  Future<bool> _confirmRestore() async {
    final l = context.appLocalizations;
    final isOverride =
        ref.read(appSettingProvider).restoreStrategy ==
        RestoreStrategy.override;
    final ok = await dialogs.showCommonDialog<bool>(
      child: Builder(
        builder: (context) => CommonDialog(
          title: l.restoreConfirmTitle,
          destructive: true,
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(
                isOverride ? l.restoreWipeAction : l.restoreConfirmAction,
              ),
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.restoreConfirmDesc,
                style: AppTextStyle.subheadline
                    .of(context)
                    .copyWith(color: context.colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              _ImpactBox(isOverride: isOverride),
            ],
          ),
        ),
      ),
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

  Future<void> _showCreateBackup() async {
    await showFormSheet<void>(
      context: context,
      builder: (_) => BackupConfirmSheet(
        onStart: () => unawaited(
          _destination == _Destination.webdav
              ? _backupOnWebDAV()
              : _backupOnLocal(),
        ),
      ),
    );
  }

  /// Restore never starts from a bare button: the source is picked first, and
  /// every source then goes through the same confirmation.
  Future<void> _showRestoreSources() async {
    final l = context.appLocalizations;
    final client = _davConnection.client;
    final source = await dialogs.showCommonDialog<_RestoreSource>(
      child: Builder(
        builder: (context) => CommonDialog(
          title: l.restoreSourceTitle,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  l.restoreSourceDesc,
                  style: AppTextStyle.caption1
                      .of(context)
                      .copyWith(color: context.colorScheme.onSurfaceVariant),
                ),
              ),
              const SizedBox(height: 8),
              ListItem(
                leading: const IconWell(AppGlyphs.importFile),
                title: Text(l.restoreSourceLocal),
                subtitle: Text(l.restoreSourceLocalDesc),
                onTap: () =>
                    Navigator.of(context).pop(_RestoreSource.localFile),
              ),
              ListItem(
                leading: const IconWell(AppGlyphs.cloudDownload),
                title: Text(l.restoreSourceWebDAV),
                subtitle: Text(l.restoreSourceWebDAVDesc),
                onTap: client == null
                    ? null
                    : () => Navigator.of(context).pop(_RestoreSource.webdav),
              ),
              ListItem(
                leading: const IconWell(AppGlyphs.resources),
                title: Text(l.restoreSourceRecord),
                subtitle: Text(l.restoreSourceRecordDesc),
                onTap: _history.isEmpty
                    ? null
                    : () => Navigator.of(context).pop(_RestoreSource.record),
              ),
            ],
          ),
        ),
      ),
    );
    if (source == null || !mounted) return;
    switch (source) {
      case _RestoreSource.localFile:
        await _restoreOnLocal();
      case _RestoreSource.webdav:
        await _restoreOnWebDAV();
      case _RestoreSource.record:
        await _showAllRecords();
    }
  }

  Future<void> _showAllRecords() async {
    final l = context.appLocalizations;
    final record = await dialogs.showCommonDialog<BackupRecord>(
      child: Builder(
        builder: (context) => CommonDialog(
          title: l.backupRecords,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final record in _history)
                ListItem(
                  leading: const IconWell(AppGlyphs.resources),
                  title: Text(
                    record.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${_formatBackupTime(record.createdAt)} · '
                    '${record.size.traffic.show} · ${record.type}',
                  ),
                  onTap: () => Navigator.of(context).pop(record),
                ),
            ],
          ),
        ),
      ),
    );
    if (record == null || !mounted) return;
    await _showRecord(record);
  }

  Future<void> _showRecord(BackupRecord record) async {
    final l = context.appLocalizations;
    final action = await dialogs.showCommonDialog<_RecordAction>(
      child: Builder(
        builder: (context) => CommonDialog(
          title: record.name,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          destructive: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '${_formatBackupTime(record.createdAt)} · '
                  '${record.size.traffic.show} · ${record.type}',
                  style: AppTextStyle.caption1
                      .of(context)
                      .copyWith(color: context.colorScheme.onSurfaceVariant),
                ),
              ),
              if (record.path == null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Text(
                    l.recordOnlyMetadata,
                    style: AppTextStyle.caption1
                        .of(context)
                        .copyWith(color: context.colorScheme.onSurfaceVariant),
                  ),
                ),
              const SizedBox(height: 8),
              ListItem(
                leading: const IconWell(AppGlyphs.importFile),
                title: Text(l.recordRestore),
                subtitle: Text(l.recordRestoreDesc),
                onTap: () => Navigator.of(context).pop(_RecordAction.restore),
              ),
              ListItem(
                leading: const IconWell(AppGlyphs.upload),
                title: Text(l.recordExport),
                subtitle: Text(l.recordExportDesc),
                onTap: () => Navigator.of(context).pop(_RecordAction.upload),
              ),
              ListItem(
                leading: const IconWell(AppGlyphs.delete),
                title: Text(
                  l.recordDelete,
                  style: TextStyle(color: context.colorScheme.destructive),
                ),
                subtitle: Text(l.recordDeleteDesc),
                onTap: () => Navigator.of(context).pop(_RecordAction.delete),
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
    if (path == null) return false;
    if (BackupFileStore.isContentUri(path)) return true;
    return File(path).existsSync();
  }

  /// Puts the record's archive on disk for the code that needs a plain path.
  /// A MediaStore entry has to be copied out first; the copy lives in the
  /// temporary directory and is removed by the caller.
  Future<String?> _materialise(BackupRecord record) async {
    final path = record.path;
    if (path == null) return null;
    if (!BackupFileStore.isContentUri(path)) {
      return File(path).existsSync() ? path : null;
    }
    final store = backupFileStore;
    if (store == null) return null;
    if (!await store.exists(path)) return null;
    final target = join(
      await appPath.tempPath,
      'record_${record.id}_${DateTime.now().millisecondsSinceEpoch}.zip',
    );
    return store.resolveToPath(source: path, targetPath: target);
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
    final archivePath = await _materialise(record);
    if (archivePath == null || !mounted) return;
    await _restore(option, (_) async => archivePath);
    await _discardMaterialised(record, archivePath);
  }

  Future<void> _exportRecord(BackupRecord record) async {
    final l = context.appLocalizations;
    if (!_archiveExists(record)) {
      await dialogs.showAlert(
        title: l.recordExport,
        message: TextSpan(text: l.recordOnlyMetadata),
      );
      return;
    }
    final archivePath = await _materialise(record);
    if (archivePath == null || !mounted) return;
    try {
      final client = _davConnection.client;
      if (client != null) {
        await _run(
          title: l.recordExport,
          successMessage: l.backupSuccess,
          task: () async {
            await client.upload(archivePath);
            return true;
          },
        );
        return;
      }
      await picker.saveFileWithPath(record.name, archivePath);
    } finally {
      await _discardMaterialised(record, archivePath);
    }
  }

  /// Drops the copy made by [_materialise]. A path the record already owned
  /// is left alone.
  Future<void> _discardMaterialised(BackupRecord record, String path) async {
    if (record.path == path) return;
    await File(path).safeDelete();
  }

  /// Deletes the record and the file it points at.
  ///
  /// An archive in the shared Downloads folder outlives an uninstall, so a
  /// reinstall may find one it does not own. Android then asks the user to
  /// confirm the deletion; the record is only dropped once the file is gone,
  /// so the list never claims a file was removed when it is still there.
  Future<void> _deleteRecord(BackupRecord record) async {
    final l = context.appLocalizations;
    final ok = await dialogs.showMessage(
      title: l.deleteBackupTitle,
      message: TextSpan(text: l.deleteBackupConfirm),
      confirmText: l.delete,
      destructive: true,
    );
    if (ok != true || !mounted) return;
    final path = record.path;
    if (path == null) {
      await removeBackupRecord(record.id);
      await _reloadHistory();
      return;
    }
    if (!BackupFileStore.isContentUri(path)) {
      await File(path).safeDelete();
      await removeBackupRecord(record.id);
      await _reloadHistory();
      return;
    }
    final store = backupFileStore;
    if (store == null) return;
    var deleted = await store.delete(path);
    if (!deleted) {
      // Written by an earlier install, so the system has to ask.
      deleted = await store.requestDelete(path);
      if (deleted) {
        deleted = !await store.exists(path);
      }
    }
    if (!deleted || !mounted) {
      await dialogs.showAlert(
        title: l.deleteBackupTitle,
        message: TextSpan(text: l.deleteBackupFailed),
      );
      return;
    }
    await removeBackupRecord(record.id);
    await _reloadHistory();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final dav = ref.watch(davSettingProvider);
    final isLoading = ref.watch(loadingProvider(LoadingTag.backup_restore));
    final statusBarTop = MediaQuery.paddingOf(context).top;
    final hasHistory = _history.isNotEmpty;
    return CommonScaffold(
      rowSeparators: false,
      isLoading: isLoading,
      title: l.backupAndRestore,
      largeTitle: true,
      body: PageLargeTitle(
        title: l.backupAndRestore,
        statusBarTop: statusBarTop,
        subtitle: Text(
          l.backupPageSubtitle,
          style: AppTextStyle.subheadline
              .of(context)
              .copyWith(color: context.colorScheme.onSurfaceVariant),
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ).copyWith(bottom: 16 + context.bottomInset),
          children: [
            _ActionBlock(
              destination: _destination,
              onDestination: (value) {
                if (value == _Destination.webdav && dav == null) {
                  // Nothing can be uploaded to a server that is not bound, so
                  // the first tap on that segment opens the binding form.
                  unawaited(_showAddWebDAV(null));
                  return;
                }
                setState(() => _destination = value);
              },
              onBackup: _showCreateBackup,
              onRestore: _showRestoreSources,
            ),
            const SizedBox(height: 12),
            _StatusCard(history: _history, onAllRecords: _showAllRecords),
            if (hasHistory) ...[
              const SizedBox(height: 12),
              _RecentCard(history: _history, onOpen: _showRecord),
            ],
            const SizedBox(height: 12),
            _WebDavCard(
              dav: dav,
              connectivity: _davConnection.value,
              onBind: () => _showAddWebDAV(dav),
              onTest: _updateDAVClient,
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
                if (_destination == _Destination.webdav) {
                  setState(() => _destination = _Destination.local);
                }
                await _reloadHistory();
              },
            ),
            const SizedBox(height: 12),
            _RestoreSettingsCard(
              strategy: ref.watch(
                appSettingProvider.select((state) => state.restoreStrategy),
              ),
              onChanged: (value) => ref
                  .read(appSettingProvider.notifier)
                  .update((state) => state.copyWith(restoreStrategy: value)),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                l.backupFooterNote,
                style: AppTextStyle.caption1
                    .of(context)
                    .copyWith(color: context.colorScheme.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _RestoreSource { localFile, webdav, record }

enum _RecordAction { upload, restore, delete }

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

/// The two actions the page exists for, at the top where a thumb reaches them.
///
/// Backup is the page's reason to exist, so it is the filled accent button;
/// restore rewrites data, so it stays a quiet outlined one behind it.
class _ActionBlock extends StatelessWidget {
  const _ActionBlock({
    required this.destination,
    required this.onDestination,
    required this.onBackup,
    required this.onRestore,
  });

  final _Destination destination;
  final ValueChanged<_Destination> onDestination;
  final VoidCallback onBackup;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final colorScheme = context.colorScheme;
    final isWebDAV = destination == _Destination.webdav;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 52,
          child: FilledButton.icon(
            onPressed: onBackup,
            icon: const GlyphIcon(AppGlyphs.upload, fill: 1, size: 20),
            label: Text(l.backupNow),
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
              shape: AppShape.full,
              textStyle: AppTextStyle.body.of(context, emphasized: true),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: onRestore,
            icon: const GlyphIcon(AppGlyphs.importFile, size: 20),
            label: Text(l.restoreBackup),
            style: OutlinedButton.styleFrom(
              foregroundColor: colorScheme.onSurface,
              side: BorderSide(color: colorScheme.outlineVariant),
              shape: AppShape.full,
              textStyle: AppTextStyle.body.of(context),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SegmentedControl<_Destination>(
          segments: [
            (_Destination.local, l.backupDestinationLocal),
            (_Destination.webdav, l.backupDestinationWebDAV),
          ],
          value: destination,
          onChanged: onDestination,
        ),
        const SizedBox(height: 8),
        Text(
          isWebDAV ? l.backupDestWebDAVHint : l.backupDestLocalHint,
          textAlign: TextAlign.center,
          style: AppTextStyle.caption1
              .of(context)
              .copyWith(color: colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// What exists, in one card.
///
/// While nothing has been backed up the card is a single line, so the first
/// screen stays about the action rather than about three empty figures and a
/// second empty card. Once a record exists it grows into the three figures and
/// the entry to the full list.
class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.history, required this.onAllRecords});

  final List<BackupRecord> history;
  final VoidCallback onAllRecords;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final colorScheme = context.colorScheme;
    if (history.isEmpty) {
      return _Card(
        child: Row(
          children: [
            const IconWell(AppGlyphs.resources, side: 40, glyphSize: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.noBackupYet,
                    style: AppTextStyle.body.of(context, emphasized: true),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l.noBackupYetDesc,
                    style: AppTextStyle.caption1
                        .of(context)
                        .copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final latest = history.first;
    final total = history.fold<int>(0, (sum, item) => sum + item.size);
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.backupOverview,
                  style: AppTextStyle.headline.of(context),
                ),
              ),
              InkWell(
                onTap: onAllRecords,
                customBorder: AppShape.full,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l.allRecords,
                        style: AppTextStyle.subheadline
                            .of(context, emphasized: true)
                            .copyWith(color: colorScheme.primary),
                      ),
                      const SizedBox(width: 2),
                      GlyphIcon(
                        AppGlyphs.chevronForward,
                        size: 14,
                        color: colorScheme.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Stat(value: '${history.length}', label: l.backupCount),
                _StatRule(color: colorScheme.outlineVariant),
                _Stat(
                  value: _formatOverviewTime(latest.createdAt),
                  label: l.recentBackup,
                ),
                _StatRule(color: colorScheme.outlineVariant),
                _Stat(value: total.traffic.show, label: l.backupSpaceUsed),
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

/// The newest two records. The full list lives behind "All records", so the
/// first screen keeps its height for the actions.
class _RecentCard extends StatelessWidget {
  const _RecentCard({required this.history, required this.onOpen});

  final List<BackupRecord> history;
  final ValueChanged<BackupRecord> onOpen;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.recentBackups, style: AppTextStyle.headline.of(context)),
          const SizedBox(height: 8),
          for (final record in history.take(2))
            _RecordTile(record: record, onOpen: () => onOpen(record)),
        ],
      ),
    );
  }
}

class _RecordTile extends StatelessWidget {
  const _RecordTile({required this.record, required this.onOpen});

  final BackupRecord record;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Material(
        color: SurfaceLevel.page.colorOf(colorScheme),
        shape: AppShape.md,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                const IconWell(AppGlyphs.resources),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        record.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.subheadline.of(context),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${_formatBackupTime(record.createdAt)} · '
                        '${record.size.traffic.show}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.caption1
                            .of(context)
                            .copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: ShapeDecoration(
                    color: colorScheme.successContainer,
                    shape: AppShape.full,
                  ),
                  child: Text(
                    record.type,
                    style: AppTextStyle.caption2
                        .of(context)
                        .copyWith(color: colorScheme.onSuccessContainer),
                  ),
                ),
              ],
            ),
          ),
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
    required this.onUnbind,
  });

  final DAVProps? dav;
  final bool? connectivity;
  final VoidCallback onBind;
  final VoidCallback onTest;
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
      (true, true) => (l.connected, colorScheme.success),
      (true, false) => (l.webdavConnectFailed, colorScheme.destructive),
    };

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.remoteBackup,
                  style: AppTextStyle.headline.of(context),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: ShapeDecoration(
                  color: color.withValues(alpha: 0.12),
                  shape: AppShape.full,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (probing)
                      const SizedBox(
                        width: 8,
                        height: 8,
                        child: CommonCircleLoading(size: 8),
                      )
                    else
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: color,
                        ),
                      ),
                    const SizedBox(width: 6),
                    Text(
                      label,
                      style: AppTextStyle.caption2
                          .of(context)
                          .copyWith(color: color),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (!bound) ...[
            Text(
              l.webdavNotBoundDesc,
              style: AppTextStyle.subheadline
                  .of(context)
                  .copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: TonalButton(
                glyph: AppGlyphs.cloudSync,
                label: l.bindWebDAV,
                onPressed: onBind,
              ),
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
                  child: TonalButton(label: l.unbind, onPressed: onUnbind),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GlyphIcon(
                AppGlyphs.lock,
                size: 15,
                color: colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l.webdavPrivacyNote,
                  style: AppTextStyle.caption1
                      .of(context)
                      .copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ],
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

/// How an archive meets what is already on the device.
///
/// Both options say what they do, because "Compatible" on its own does not
/// tell anyone whether their own profiles survive. The scope row is read-only:
/// the archive task always collects every category, and a switch that looked
/// like it could narrow it would only mislead.
class _RestoreSettingsCard extends StatelessWidget {
  const _RestoreSettingsCard({required this.strategy, required this.onChanged});

  final RestoreStrategy strategy;
  final ValueChanged<RestoreStrategy> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final colorScheme = context.colorScheme;
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.restoreSettings, style: AppTextStyle.headline.of(context)),
          const SizedBox(height: 4),
          Text(
            l.restoreSettingsDesc,
            style: AppTextStyle.subheadline
                .of(context)
                .copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          _StrategyOption(
            title: l.restoreStrategyCompatible,
            description: l.restoreStrategyCompatibleDesc,
            badge: l.defaultLabel,
            selected: strategy == RestoreStrategy.compatible,
            onTap: () => onChanged(RestoreStrategy.compatible),
          ),
          const SizedBox(height: 8),
          _StrategyOption(
            title: l.restoreStrategyOverride,
            description: l.restoreStrategyOverrideDesc,
            selected: strategy == RestoreStrategy.override,
            onTap: () => onChanged(RestoreStrategy.override),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Divider(height: 1, color: colorScheme.outlineVariant),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.backupScopeCurrent,
                        style: AppTextStyle.body.of(context),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l.backupScopeAllDesc,
                        style: AppTextStyle.caption1
                            .of(context)
                            .copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  l.backupScopeAll,
                  style: AppTextStyle.caption1
                      .of(context)
                      .copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StrategyOption extends StatelessWidget {
  const _StrategyOption({
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
    this.badge,
  });

  final String title;
  final String description;
  final String? badge;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Material(
      color: selected
          ? colorScheme.primaryContainer.withValues(alpha: 0.5)
          : SurfaceLevel.page.colorOf(colorScheme),
      shape: AppShape.md,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: SizedBox.square(
                  dimension: 20,
                  child: Center(
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selected
                              ? colorScheme.primary
                              : colorScheme.outlineVariant,
                          width: 2,
                        ),
                      ),
                      child: selected
                          ? Center(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: colorScheme.primary,
                                ),
                              ),
                            )
                          : null,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: AppTextStyle.subheadline.of(
                              context,
                              emphasized: true,
                            ),
                          ),
                        ),
                        if (badge != null) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 1,
                            ),
                            decoration: ShapeDecoration(
                              color: colorScheme.primary.withValues(
                                alpha: 0.12,
                              ),
                              shape: AppShape.full,
                            ),
                            child: Text(
                              badge!,
                              style: AppTextStyle.caption2
                                  .of(context, emphasized: true)
                                  .copyWith(color: colorScheme.primary),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      description,
                      style: AppTextStyle.caption1
                          .of(context)
                          .copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What a restore touches, stated before the strategy sheet appears.
///
/// The box follows the strategy: an override wipes first, so it wears the
/// destructive tint; a merge keeps what is already there, so it stays a
/// warning rather than an alarm.
class _ImpactBox extends StatelessWidget {
  const _ImpactBox({required this.isOverride});

  final bool isOverride;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final colorScheme = context.colorScheme;
    final tint = isOverride ? colorScheme.destructive : colorScheme.warning;
    final fill = isOverride
        ? colorScheme.errorContainer
        : colorScheme.warningContainer;
    final onFill = isOverride
        ? colorScheme.onErrorContainer
        : colorScheme.onWarningContainer;
    final strategy = isOverride
        ? '${l.restoreStrategyOverride} · ${l.restoreStrategyOverrideDesc}'
        : '${l.restoreStrategyCompatible} · ${l.restoreStrategyCompatibleDesc}';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(color: fill, shape: AppShape.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ImpactLine(
            label: l.restoreImpactStrategy,
            value: strategy,
            color: tint,
            onFill: onFill,
          ),
          const SizedBox(height: 6),
          _ImpactLine(
            label: l.restoreImpactOverwritten,
            value: l.restoreImpactOverwrittenItems,
            color: tint,
            onFill: onFill,
          ),
          const SizedBox(height: 6),
          _ImpactLine(
            label: l.restoreImpactUnaffected,
            value: l.restoreImpactUnaffectedItems,
            color: tint,
            onFill: onFill,
          ),
        ],
      ),
    );
  }
}

class _ImpactLine extends StatelessWidget {
  const _ImpactLine({
    required this.label,
    required this.value,
    required this.color,
    required this.onFill,
  });

  final String label;
  final String value;
  final Color color;
  final Color onFill;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.caption2
              .of(context, emphasized: true)
              .copyWith(color: color),
        ),
        const SizedBox(height: 1),
        Text(
          value,
          style: AppTextStyle.caption1.of(context).copyWith(color: onFill),
        ),
      ],
    );
  }
}

/// One surface for every card on the page, so their corner, padding and gap
/// stay the same whichever block is being read.
class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    // A Material ancestor is required: rows paint their ink on the nearest
    // Material, and a plain DecoratedBox would swallow the splash.
    return Material(
      color: SurfaceLevel.card.colorOf(colorScheme),
      shape: AppShape.xl,
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    );
  }
}

/// The confirmation sheet behind "Back up now". The scope list is a statement
/// of what the archive task already collects; it is not a set of toggles, so
/// nobody can uncheck a category and later wonder why a restore came back
/// incomplete.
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
                GlyphIcon(
                  AppGlyphs.checkCircle,
                  size: 20,
                  color: context.colorScheme.success,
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
