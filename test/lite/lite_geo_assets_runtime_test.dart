import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:skyward/lite/lite_geo_assets.dart';

const _benchmarkMode = String.fromEnvironment(
  'SKYWARD_LITE_GEO_BENCHMARK_MODE',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  if (_benchmarkMode == 'raw') {
    test('measures first initialization from raw routing assets', () async {
      final directory = await Directory.systemTemp.createTemp(
        'lite-geo-raw-benchmark-',
      );
      addTearDown(() => directory.delete(recursive: true));
      var copiedBytes = 0;
      final stopwatch = Stopwatch()..start();

      for (final fileName in liteGeoAssetNames) {
        final data = await rootBundle.load('assets/data/$fileName');
        final bytes = data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        );
        await File(
          p.join(directory.path, fileName),
        ).writeAsBytes(bytes, flush: true);
        copiedBytes += bytes.length;
      }

      stopwatch.stop();
      expect(copiedBytes, greaterThan(40 * 1024 * 1024));
      print('LITE_GEO_RAW_MS=${stopwatch.elapsedMilliseconds}');
      print('LITE_GEO_RAW_BYTES=$copiedBytes');
    });
    return;
  }

  if (_benchmarkMode == 'xz') {
    test(
      'loads all compressed routing assets and measures cold install',
      () async {
        final sourcePath = Platform.environment['SKYWARD_LITE_GEO_SOURCE_DIR'];
        expect(sourcePath, isNotNull);
        final directory = await Directory.systemTemp.createTemp(
          'lite-geo-xz-benchmark-',
        );
        addTearDown(() => directory.delete(recursive: true));

        final result = await installLiteGeoAssets(
          homePath: directory.path,
          loadAsset: rootBundle.load,
        );

        expect(result.installedFiles, 4);
        expect(result.cachedFiles, 0);
        expect(result.compressedFiles, 4);
        expect(result.rawFallbackFiles, 0);
        expect(result.uncompressedBytes, greaterThan(40 * 1024 * 1024));

        for (final fileName in liteGeoAssetNames) {
          final expected = await File(
            p.join(sourcePath!, fileName),
          ).readAsBytes();
          final actual = await File(
            p.join(directory.path, fileName),
          ).readAsBytes();
          expect(actual, orderedEquals(expected), reason: fileName);
        }

        print('LITE_GEO_XZ_MS=${result.elapsed.inMilliseconds}');
        print('LITE_GEO_XZ_BYTES=${result.uncompressedBytes}');
      },
    );
    return;
  }

  test(
    'run this benchmark from the Lite Android workflow',
    () {},
    skip: 'Set SKYWARD_LITE_GEO_BENCHMARK_MODE to raw or xz.',
  );
}
