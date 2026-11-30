import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skyward/lite/lite_flavor.dart';
import 'package:skyward/lite/lite_root.dart';

void main() {
  test('Lite root is selected only for the Lite build', () {
    const standardRoot = SizedBox(key: ValueKey('standard-root'));
    const liteRoot = LiteRoot();

    expect(
      applicationRootForBuild(
        standardRoot: standardRoot,
        liteRoot: liteRoot,
        liteBuild: false,
      ),
      same(standardRoot),
    );
    expect(
      applicationRootForBuild(
        standardRoot: standardRoot,
        liteRoot: liteRoot,
        liteBuild: true,
      ),
      same(liteRoot),
    );
  });

  test('Dart test builds do not opt into Lite by default', () {
    expect(isSkywardLiteBuild, isFalse);
  });

  test('private route bypass is fixed only for Lite Android', () {
    expect(
      shouldBypassPrivateRoutes(
        isAndroid: true,
        isLiteBuild: true,
        configured: false,
      ),
      isTrue,
    );
    expect(
      shouldBypassPrivateRoutes(
        isAndroid: true,
        isLiteBuild: false,
        configured: false,
      ),
      isFalse,
    );
    expect(
      shouldBypassPrivateRoutes(
        isAndroid: false,
        isLiteBuild: true,
        configured: false,
      ),
      isFalse,
    );
    expect(
      shouldBypassPrivateRoutes(
        isAndroid: true,
        isLiteBuild: false,
        configured: true,
      ),
      isTrue,
    );
  });
}
