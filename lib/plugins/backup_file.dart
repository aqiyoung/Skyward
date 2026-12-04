import 'dart:io';

import 'package:skyward/common/common.dart';
import 'package:flutter/services.dart';

/// A backup archive that lives in the shared Downloads folder.
///
/// The app's own data directory is removed on uninstall, so an archive kept
/// there does not outlive the app. `Download/Skyward` does, which is what a
/// backup is for. Scoped storage does not allow a plain file path there, so
/// the archive is addressed by the content URI MediaStore handed out when it
/// was written.
class BackupFileStore {
  BackupFileStore._();

  static final instance = BackupFileStore._();

  static const _methodChannel = MethodChannel('$packageName/backupFile');

  /// Copies [sourcePath] into `Download/Skyward` as [fileName] and returns
  /// the URI of the entry it created, or null when the copy failed.
  Future<String?> write({
    required String sourcePath,
    required String fileName,
  }) {
    return _methodChannel.invokeMethod<String>('write', {
      'sourcePath': sourcePath,
      'fileName': fileName,
    });
  }

  /// Copies the entry behind [uri] to [targetPath], because the archive
  /// reader and the WebDAV client both work on plain paths.
  Future<bool> read({required String uri, required String targetPath}) async {
    final ok = await _methodChannel.invokeMethod<bool>('read', {
      'uri': uri,
      'targetPath': targetPath,
    });
    return ok ?? false;
  }

  Future<bool> exists(String uri) async {
    final ok = await _methodChannel.invokeMethod<bool>('exists', {'uri': uri});
    return ok ?? false;
  }

  /// Removes the entry. Returns true when it is gone.
  ///
  /// A file this install wrote is deleted directly. One written before a
  /// reinstall no longer belongs to the app, so Android asks the user to
  /// confirm; [requestDelete] raises that dialog and returns whether they
  /// agreed.
  Future<bool> delete(String uri) async {
    final ok = await _methodChannel.invokeMethod<bool>('delete', {'uri': uri});
    return ok ?? false;
  }

  /// Shows the system confirmation for an entry this app no longer owns.
  /// Returns false when the platform cannot show one.
  Future<bool> requestDelete(String uri) async {
    final ok = await _methodChannel.invokeMethod<bool>('requestDelete', {
      'uri': uri,
    });
    return ok ?? false;
  }

  /// True when [value] names a MediaStore entry rather than a plain file.
  static bool isContentUri(String? value) =>
      value != null && value.startsWith('content://');

  /// Materialises an archive for code that needs a real path. A plain path is
  /// handed back untouched; a content URI is copied to [targetPath].
  Future<String?> resolveToPath({
    required String source,
    required String targetPath,
  }) async {
    if (!isContentUri(source)) {
      return File(source).existsSync() ? source : null;
    }
    final ok = await read(uri: source, targetPath: targetPath);
    return ok ? targetPath : null;
  }
}

final backupFileStore = system.isAndroid ? BackupFileStore.instance : null;
