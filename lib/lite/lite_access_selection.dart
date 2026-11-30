import 'package:skyward/models/models.dart';

const _googlePlayServicesPackage = 'com.google.android.gms';

AccessControlProps liteSmartSelection({
  required AccessControlProps state,
  required List<Package> packages,
  required Set<String> chinaPackageNames,
}) {
  final packageNames = packages
      .where(
        (package) =>
            (!state.isFilterNonInternetApp || package.internet) &&
            (!package.system ||
                package.packageName == _googlePlayServicesPackage) &&
            (!package.packageName.startsWith('com.google.') ||
                package.packageName == _googlePlayServicesPackage),
      )
      .map((package) => package.packageName);
  return state.copyWith(
    acceptList: packageNames
        .where((name) => !chinaPackageNames.contains(name))
        .toList(),
    rejectList: packageNames.where(chinaPackageNames.contains).toList(),
  );
}
