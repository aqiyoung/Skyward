import 'dart:async';
import 'dart:io';

import 'package:skyward/common/common.dart';
import 'package:skyward/common/dav_client.dart';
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

/// The same archive, two destinations.
///
/// The cards read as "off the phone, then on it": a WebDAV server the user
/// already owns, then a file the system picker hands back. Nothing here needs
/// an account this app runs — the server row is a place to put a copy, not a
/// subscription, and it stays absent until someone binds one.
///
/// The restore strategy is a card of its own because both cards above consult
/// it: it decides how an archive meets what is already on the device, whether
/// the bytes came from a server or from a file.
class BackupAndRestore extends ConsumerStatefulWidget {
  const BackupAndRestore({super.key, this.connection});

  /// The reachability probe, owned by the page unless a test hands one in: it
  /// pings the bound server on open, and a widget test has no server to answer.
  final DAVConnectionController? connection;

  @override
  ConsumerState<BackupAndRestore> createState() => _BackupAndRestoreState();
}

class _BackupAndRestoreState extends ConsumerState<BackupAndRestore> {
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

  Future<void> _backup(
    BackupDelivery deliver, {
    required String name,
    required String type,
  }) async {
    final appLocalizations = context.appLocalizations;
    await _run(
      title: appLocalizations.backup,
      successMessage: appLocalizations.backupSuccess,
      task: () async {
        int? size;
        final ok = await ref.read(backupActionProvider.notifier).backup((
          archivePath,
        ) async {
          final archive = File(archivePath);
          if (await archive.exists()) size = await archive.length();
          return deliver(archivePath);
        });
        if (ok && size != null) {
          final now = DateTime.now();
          await addBackupRecord(
            BackupRecord(
              id: now.microsecondsSinceEpoch.toString(),
              name: name,
              createdAt: now,
              size: size!,
              type: type,
            ),
          );
          await _reloadHistory();
        }
        return ok;
      },
    );
  }

  Future<void> _restore(RestoreOption option, BackupFetch fetch) {
    final appLocalizations = context.appLocalizations;
    return _run(
      title: appLocalizations.restore,
      successMessage: appLocalizations.restoreSuccess,
      task: () =>
          ref.read(backupActionProvider.notifier).restore(option, fetch),
    );
  }

  Future<RestoreOption?> _pickRestoreOption() {
    return dialogs.showCommonDialog<RestoreOption>(
      child: const RestoreOptionsDialog(),
    );
  }

  Future<void> _backupOnWebDAV() async {
    final appLocalizations = context.appLocalizations;
    final client = _davConnection.client;
    if (client == null) return;
    await _backup(
      (archivePath) async {
        await client.upload(archivePath);
        return true;
      },
      name: ref.read(davSettingProvider)?.fileName ?? defaultDavFileName,
      type: appLocalizations.remote,
    );
  }

  Future<void> _restoreOnWebDAV() async {
    final client = _davConnection.client;
    if (client == null) return;
    final option = await _pickRestoreOption();
    if (option == null || !mounted) return;
    await _restore(option, (downloadPath) async {
      await client.download(downloadPath);
      return downloadPath;
    });
  }

  Future<void> _backupOnLocal() {
    final appLocalizations = context.appLocalizations;
    return _backup(
      (archivePath) async {
        final savedPath = await picker.saveFileWithPath(
          getBackupFileName(),
          archivePath,
        );
        return savedPath != null;
      },
      name: getBackupFileName(),
      type: appLocalizations.local,
    );
  }

  Future<void> _restoreOnLocal() async {
    final option = await _pickRestoreOption();
    if (option == null || !mounted) return;
    final file = await picker.pickerFile();
    final path = file?.path;
    if (path == null || !mounted) return;
    await _restore(option, (_) async => path);
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final dav = ref.watch(davSettingProvider);
    final isLoading = ref.watch(loadingProvider(LoadingTag.backup_restore));
    final statusBarTop = MediaQuery.paddingOf(context).top;
    return CommonScaffold(
      rowSeparators: false,
      isLoading: isLoading,
      title: appLocalizations.backupAndRestore,
      largeTitle: true,
      body: PageLargeTitle(
        title: appLocalizations.backupAndRestore,
        statusBarTop: statusBarTop,
        subtitle: Text(
          appLocalizations.backupAndRestore,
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
              connected: _davConnection.value == true,
              onBind: () => _showAddWebDAV(dav),
              onTest: _updateDAVClient,
              onUpload: _backupOnWebDAV,
              onBrowse: _restoreOnWebDAV,
              onUnbind: () async {
                final ok = await dialogs.showMessage(
                  title: appLocalizations.remote,
                  message: TextSpan(text: appLocalizations.pleaseBindWebDAV),
                );
                if (ok != true || !mounted) return;
                ref.read(davSettingProvider.notifier).update((_) => null);
                await _reloadHistory();
              },
            ),
            const SizedBox(height: 16),
            _LocalCard(onBackup: _backupOnLocal, onRestore: _restoreOnLocal),
            const SizedBox(height: 16),
            _HistoryCard(
              history: _history,
              onDelete: (record) async {
                final ok = await dialogs.showMessage(
                  title: record.name,
                  message: TextSpan(text: appLocalizations.noInfo),
                );
                if (ok != true) return;
                await removeBackupRecord(record.id);
                await _reloadHistory();
              },
            ),
            const SizedBox(height: 16),
            generateSection(
              title: appLocalizations.options,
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}

String _formatBackupTime(DateTime time) =>
    '${time.month.toString().padLeft(2, '0')}-${time.day.toString().padLeft(2, '0')} '
    '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.history});

  final List<BackupRecord> history;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final latest = history.isEmpty ? null : history.first;
    final total = history.fold<int>(0, (sum, item) => sum + item.size);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: SurfaceLevel.card.colorOf(colorScheme),
        shape: AppShape.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF16A34A),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.appLocalizations.backupAndRestore,
                  style: AppTextStyle.headline.of(context),
                ),
              ),
              Text(
                context.appLocalizations.local,
                style: AppTextStyle.caption1
                    .of(context)
                    .copyWith(color: colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _Stat(
                value: '${history.length}',
                label: context.appLocalizations.backupCount,
              ),
              _Stat(
                value: latest == null
                    ? '--'
                    : _formatBackupTime(latest.createdAt),
                label: context.appLocalizations.time,
              ),
              _Stat(
                value: total == 0 ? '--' : total.traffic.show,
                label: context.appLocalizations.size,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: ShapeDecoration(
          color: SurfaceLevel.page.colorOf(context.colorScheme),
          shape: AppShape.md,
        ),
        child: Column(
          children: [
            Text(value, style: AppTextStyle.title1.of(context)),
            const SizedBox(height: 3),
            Text(
              label,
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

class _WebDavCard extends StatelessWidget {
  const _WebDavCard({
    required this.dav,
    required this.connected,
    required this.onBind,
    required this.onTest,
    required this.onUpload,
    required this.onBrowse,
    required this.onUnbind,
  });

  final DAVProps? dav;
  final bool connected;
  final VoidCallback onBind;
  final VoidCallback onTest;
  final VoidCallback onUpload;
  final VoidCallback onBrowse;
  final VoidCallback onUnbind;

  @override
  Widget build(BuildContext context) {
    final l = context.appLocalizations;
    final bound = dav != null;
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
                child: Text(l.remote, style: AppTextStyle.headline.of(context)),
              ),
              Text(
                bound ? (connected ? l.connectivity : l.noInfo) : l.noInfo,
                style: AppTextStyle.caption1
                    .of(context)
                    .copyWith(
                      color: bound && connected
                          ? const Color(0xFF16A34A)
                          : context.colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l.webdavDesc,
            style: AppTextStyle.body
                .of(context)
                .copyWith(color: context.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          if (!bound)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TonalButton(label: l.bind, onPressed: onBind),
            )
          else ...[
            ListItem(
              leading: const IconWell(AppGlyphs.cloudSync),
              title: Text(dav!.user),
              subtitle: Text(dav!.fileName),
              trailing: TonalButton(label: l.edit, onPressed: onBind),
            ),
            Row(
              children: [
                Expanded(
                  child: TonalButton(label: l.connectivity, onPressed: onTest),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TonalButton(label: l.backup, onPressed: onUpload),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TonalButton(label: l.restore, onPressed: onBrowse),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TonalButton(label: l.bind, onPressed: onUnbind),
            ),
          ],
        ],
      ),
    );
  }
}

class _LocalCard extends StatelessWidget {
  const _LocalCard({required this.onBackup, required this.onRestore});

  final VoidCallback onBackup;
  final VoidCallback onRestore;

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
          Text(l.local, style: AppTextStyle.headline.of(context)),
          const SizedBox(height: 8),
          ListItem(
            leading: const IconWell(AppGlyphs.export),
            onTap: onBackup,
            title: Text(l.backup),
            subtitle: Text(l.backupFullDesc),
            trailing: const GlyphIcon(AppGlyphs.openExternal, size: 18),
          ),
          ListItem(
            leading: const IconWell(AppGlyphs.importFile),
            onTap: onRestore,
            title: Text(l.restore),
            subtitle: Text(l.restoreFullDesc),
            trailing: const GlyphIcon(AppGlyphs.openExternal, size: 18),
          ),
        ],
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.history, required this.onDelete});

  final List<BackupRecord> history;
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
          Text(l.backup, style: AppTextStyle.headline.of(context)),
          const SizedBox(height: 8),
          if (history.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text(
                  l.noInfo,
                  style: AppTextStyle.body
                      .of(context)
                      .copyWith(color: context.colorScheme.onSurfaceVariant),
                ),
              ),
            )
          else
            for (final record in history)
              ListItem(
                leading: const IconWell(AppGlyphs.export),
                title: Text(record.name),
                subtitle: Text(
                  '${_formatBackupTime(record.createdAt)} · ${record.size.traffic.show} · ${record.type}',
                ),
                trailing: Tooltip(
                  message: l.restore,
                  child: InkWell(
                    onTap: () => onDelete(record),
                    child: const Padding(
                      padding: EdgeInsets.all(8),
                      child: GlyphIcon(AppGlyphs.block, size: 18),
                    ),
                  ),
                ),
              ),
        ],
      ),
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
