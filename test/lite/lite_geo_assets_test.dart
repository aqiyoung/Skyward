import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show FlutterError;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:skyward/lite/lite_geo_assets.dart';

const _xzFixtures = <String, String>{
  'GEOIP.metadb':
      '/Td6WFoAAATm1rRGAgAhARYAAAB0L+WjAQAZbGl0ZS14ei10ZXN0OkdFT0lQLm1ldGFkYgoAAACpcDGqlhN92AABMhogGJQwH7bzfQEAAAAABFla',
  'GEOIP.dat':
      '/Td6WFoAAATm1rRGAgAhARYAAAB0L+WjAQAWbGl0ZS14ei10ZXN0OkdFT0lQLmRhdAoAAMEZxS50RM6sAAEvF4EISbEftvN9AQAAAAAEWVo=',
  'GEOSITE.dat':
      '/Td6WFoAAATm1rRGAgAhARYAAAB0L+WjAQAYbGl0ZS14ei10ZXN0OkdFT1NJVEUuZGF0CgAAAAAa4EXv/nCgogABMRlZGrCCH7bzfQEAAAAABFla',
  'ASN.mmdb':
      '/Td6WFoAAATm1rRGAgAhARYAAAB0L+WjAQAVbGl0ZS14ei10ZXN0OkFTTi5tbWRiCgAAAGOZt4M0TvnAAAEuFlYJVd8ftvN9AQAAAAAEWVo=',
};

ByteData _asByteData(Uint8List bytes) =>
    ByteData.view(bytes.buffer, bytes.offsetInBytes, bytes.lengthInBytes);

void main() {
  test('decompresses and installs all four Lite routing assets', () async {
    final directory = await Directory.systemTemp.createTemp('lite-geo-xz-');
    addTearDown(() => directory.delete(recursive: true));
    final loadedAssets = <String>[];

    final result = await installLiteGeoAssets(
      homePath: directory.path,
      loadAsset: (assetName) async {
        loadedAssets.add(assetName);
        final fileName = p
            .basename(assetName)
            .replaceFirst(RegExp(r'\.xz$'), '');
        return _asByteData(base64Decode(_xzFixtures[fileName]!));
      },
    );

    expect(result.installedFiles, 4);
    expect(result.cachedFiles, 0);
    expect(result.compressedFiles, 4);
    expect(result.rawFallbackFiles, 0);
    expect(loadedAssets, [
      for (final fileName in liteGeoAssetNames) 'assets/data/$fileName.xz',
    ]);

    var expectedBytes = 0;
    for (final fileName in liteGeoAssetNames) {
      final expected = utf8.encode('lite-xz-test:$fileName\n');
      expectedBytes += expected.length;
      expect(
        await File(p.join(directory.path, fileName)).readAsBytes(),
        orderedEquals(expected),
      );
    }
    expect(result.uncompressedBytes, expectedBytes);
  });

  test(
    'reuses already installed routing assets without loading them again',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'lite-geo-cache-',
      );
      addTearDown(() => directory.delete(recursive: true));
      for (final fileName in liteGeoAssetNames) {
        await File(
          p.join(directory.path, fileName),
        ).writeAsString('cached:$fileName');
      }
      var loadCount = 0;

      final result = await installLiteGeoAssets(
        homePath: directory.path,
        loadAsset: (assetName) async {
          loadCount++;
          throw StateError('Unexpected asset load: $assetName');
        },
      );

      expect(loadCount, 0);
      expect(result.installedFiles, 0);
      expect(result.cachedFiles, 4);
      expect(result.compressedFiles, 0);
      expect(result.uncompressedBytes, 0);
    },
  );

  test('falls back to raw assets for local Lite development builds', () async {
    final directory = await Directory.systemTemp.createTemp('lite-geo-raw-');
    addTearDown(() => directory.delete(recursive: true));

    final result = await installLiteGeoAssets(
      homePath: directory.path,
      loadAsset: (assetName) async {
        if (assetName.endsWith('.xz')) {
          throw FlutterError('Unable to load asset: $assetName');
        }
        return _asByteData(Uint8List.fromList(utf8.encode(assetName)));
      },
    );

    expect(result.installedFiles, 4);
    expect(result.compressedFiles, 0);
    expect(result.rawFallbackFiles, 4);
    for (final fileName in liteGeoAssetNames) {
      expect(
        await File(p.join(directory.path, fileName)).readAsString(),
        'assets/data/$fileName',
      );
    }
  });

  test('does not leave a partial output when an XZ asset is corrupt', () async {
    final directory = await Directory.systemTemp.createTemp(
      'lite-geo-invalid-',
    );
    addTearDown(() => directory.delete(recursive: true));

    await expectLater(
      installLiteGeoAssets(
        homePath: directory.path,
        loadAsset: (_) async =>
            _asByteData(Uint8List.fromList([0, 1, 2, 3, 4, 5])),
      ),
      throwsA(anything),
    );

    expect(await directory.list().toList(), isEmpty);
  });
}
