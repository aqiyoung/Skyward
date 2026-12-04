import 'dart:convert';

import 'package:skyward/common/preferences.dart';

/// A backup this device actually created, kept for the history section.
class BackupRecord {
  const BackupRecord({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.size,
    required this.type,
    this.version,
    this.path,
  });

  final String id;
  final String name;
  final DateTime createdAt;
  final int size;
  final String type;

  /// Format of the archive, when the record was written by a version that
  /// stored it. Older records legitimately leave this blank.
  final int? version;

  /// A private copy of the archive. Keeping it is what makes restore, export
  /// and upload from a history row real instead of decorative.
  final String? path;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'createdAt': createdAt.toIso8601String(),
    'size': size,
    'type': type,
    'version': version,
    'path': path,
  };

  static BackupRecord? fromJson(Object? value) {
    if (value is! Map) return null;
    final id = value['id'];
    final name = value['name'];
    final createdAt = value['createdAt'];
    final size = value['size'];
    final type = value['type'];
    final version = value['version'];
    final path = value['path'];
    if (id is! String || name is! String || createdAt is! String) return null;
    final time = DateTime.tryParse(createdAt);
    if (time == null) return null;
    return BackupRecord(
      id: id,
      name: name,
      createdAt: time,
      size: size is int ? size : 0,
      type: type is String ? type : '',
      version: version is int ? version : null,
      path: path is String && path.isNotEmpty ? path : null,
    );
  }
}

const _historyKey = 'backupHistory';
const _historyLimit = 20;

Future<List<BackupRecord>> loadBackupHistory() async {
  final raw = await preferences.getString(_historyKey);
  if (raw == null || raw.isEmpty) return const [];
  try {
    final decoded = json.decode(raw);
    if (decoded is! List) return const [];
    return decoded.map(BackupRecord.fromJson).whereType<BackupRecord>().toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  } catch (_) {
    return const [];
  }
}

Future<void> addBackupRecord(BackupRecord record) async {
  final records = await loadBackupHistory();
  final next = [record, ...records.where((item) => item.id != record.id)];
  await _save(next.take(_historyLimit).toList());
}

Future<void> removeBackupRecord(String id) async {
  final records = await loadBackupHistory();
  await _save(records.where((item) => item.id != id).toList());
}

Future<void> _save(List<BackupRecord> records) async {
  await preferences.setString(
    _historyKey,
    json.encode(records.map((item) => item.toJson()).toList()),
  );
}
