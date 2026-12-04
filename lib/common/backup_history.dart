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
  });

  final String id;
  final String name;
  final DateTime createdAt;
  final int size;
  final String type;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'createdAt': createdAt.toIso8601String(),
    'size': size,
    'type': type,
  };

  static BackupRecord? fromJson(Object? value) {
    if (value is! Map) return null;
    final id = value['id'];
    final name = value['name'];
    final createdAt = value['createdAt'];
    final size = value['size'];
    final type = value['type'];
    if (id is! String || name is! String || createdAt is! String) return null;
    final time = DateTime.tryParse(createdAt);
    if (time == null) return null;
    return BackupRecord(
      id: id,
      name: name,
      createdAt: time,
      size: size is int ? size : 0,
      type: type is String ? type : '',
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
