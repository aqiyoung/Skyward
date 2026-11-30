import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart' show XZDecoder;
import 'package:flutter/foundation.dart' show FlutterError, compute;
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:skyward/common/constant.dart';

const liteGeoAssetNames = <String>[MMDB, GEOIP, GEOSITE, ASN];

typedef LiteGeoAssetLoader = Future<ByteData> Function(String assetName);

class LiteGeoAssetsInstallResult {
  const LiteGeoAssetsInstallResult({
    required this.elapsed,
    required this.installedFiles,
    required this.cachedFiles,
    required this.compressedFiles,
    required this.rawFallbackFiles,
    required this.uncompressedBytes,
  });

  final Duration elapsed;
  final int installedFiles;
  final int cachedFiles;
  final int compressedFiles;
  final int rawFallbackFiles;
  final int uncompressedBytes;
}

/// Installs the routing databases used by the Lite proxy core.
///
/// Release builds bundle each database as an XZ asset. A raw-asset fallback
/// keeps local Lite development builds functional before the workflow has
/// prepared those compressed assets.
Future<LiteGeoAssetsInstallResult> installLiteGeoAssets({
  required String homePath,
  required LiteGeoAssetLoader loadAsset,
}) async {
  final stopwatch = Stopwatch()..start();
  var installedFiles = 0;
  var cachedFiles = 0;
  var compressedFiles = 0;
  var rawFallbackFiles = 0;
  var uncompressedBytes = 0;

  for (final fileName in liteGeoAssetNames) {
    final destination = File(p.join(homePath, fileName));
    if (await destination.exists()) {
      cachedFiles++;
      continue;
    }

    late final ByteData assetData;
    var isCompressed = false;
    try {
      assetData = await loadAsset('assets/data/$fileName.xz');
      isCompressed = true;
    } on FlutterError {
      assetData = await loadAsset('assets/data/$fileName');
    }

    final assetBytes = assetData.buffer.asUint8List(
      assetData.offsetInBytes,
      assetData.lengthInBytes,
    );
    final temporary = File(
      '${destination.path}.tmp-$pid-${DateTime.now().microsecondsSinceEpoch}',
    );

    try {
      final outputSize = isCompressed
          ? await compute<List<Object?>, int>(_decodeXzAssetToFile, <Object?>[
              assetBytes,
              temporary.path,
            ], debugLabel: 'lite-geo-$fileName')
          : await _writeRawAsset(temporary, assetBytes);

      if (outputSize <= 0) {
        throw FormatException('Lite routing asset "$fileName" is empty.');
      }

      if (isCompressed) {
        compressedFiles++;
      } else {
        rawFallbackFiles++;
      }

      if (await destination.exists()) {
        await temporary.delete();
        cachedFiles++;
      } else {
        await temporary.rename(destination.path);
        installedFiles++;
        uncompressedBytes += outputSize;
      }
    } catch (_) {
      try {
        if (await temporary.exists()) await temporary.delete();
      } on FileSystemException {
        // Preserve the original decode or write error.
      }
      rethrow;
    }
  }

  stopwatch.stop();
  return LiteGeoAssetsInstallResult(
    elapsed: stopwatch.elapsed,
    installedFiles: installedFiles,
    cachedFiles: cachedFiles,
    compressedFiles: compressedFiles,
    rawFallbackFiles: rawFallbackFiles,
    uncompressedBytes: uncompressedBytes,
  );
}

Future<int> _writeRawAsset(File output, Uint8List bytes) async {
  await output.writeAsBytes(bytes, flush: true);
  return bytes.length;
}

Future<int> _decodeXzAssetToFile(List<Object?> message) async {
  final compressedBytes = message[0] as Uint8List;
  final outputPath = message[1] as String;
  final decodedBytes = XZDecoder().decodeBytes(
    compressedBytes,
    verify: true,
    throwOnError: true,
  );
  await File(outputPath).writeAsBytes(decodedBytes, flush: true);
  return decodedBytes.length;
}
