import 'package:flutter_test/flutter_test.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/lite/lite_access_selection.dart';
import 'package:skyward/models/models.dart';

void main() {
  test('smart selection skips system services except Google Play services', () {
    const state = AccessControlProps(
      mode: AccessControlMode.rejectSelected,
      isFilterNonInternetApp: true,
    );
    final packages = [
      const Package(
        packageName: 'org.mozilla.firefox',
        label: 'Firefox',
        system: false,
        internet: true,
        lastUpdateTime: 1,
      ),
      const Package(
        packageName: 'com.tencent.mm',
        label: 'WeChat',
        system: false,
        internet: true,
        lastUpdateTime: 2,
      ),
      const Package(
        packageName: 'com.android.systemui',
        label: 'System UI',
        system: true,
        internet: true,
        lastUpdateTime: 3,
      ),
      const Package(
        packageName: 'com.google.android.gms',
        label: 'Google Play services',
        system: true,
        internet: true,
        lastUpdateTime: 4,
      ),
      const Package(
        packageName: 'com.google.android.apps.maps',
        label: 'Maps',
        system: false,
        internet: true,
        lastUpdateTime: 5,
      ),
      const Package(
        packageName: 'com.example.offline',
        label: 'Offline app',
        system: false,
        internet: false,
        lastUpdateTime: 6,
      ),
    ];

    final selected = liteSmartSelection(
      state: state,
      packages: packages,
      chinaPackageNames: {'com.tencent.mm'},
    );

    expect(selected.acceptList, [
      'org.mozilla.firefox',
      'com.google.android.gms',
    ]);
    expect(selected.rejectList, ['com.tencent.mm']);
    expect(selected.currentList, ['com.tencent.mm']);
  });

  test('smart selection honors the no-network-app filter setting', () {
    const state = AccessControlProps(isFilterNonInternetApp: false);
    const package = Package(
      packageName: 'com.example.offline',
      label: 'Offline app',
      system: false,
      internet: false,
      lastUpdateTime: 1,
    );

    final selected = liteSmartSelection(
      state: state,
      packages: [package],
      chinaPackageNames: const {},
    );

    expect(selected.acceptList, ['com.example.offline']);
  });
}
