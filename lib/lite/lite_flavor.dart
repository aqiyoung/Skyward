import 'package:flutter/widgets.dart';

const bool isSkywardLiteBuild = bool.fromEnvironment('SKYWARD_LITE');

bool shouldBypassPrivateRoutes({
  required bool isAndroid,
  required bool isLiteBuild,
  required bool? configured,
}) {
  return (isAndroid && isLiteBuild) || (configured ?? false);
}

Widget applicationRootForBuild({
  required Widget standardRoot,
  required Widget liteRoot,
  bool? liteBuild,
}) {
  return (liteBuild ?? isSkywardLiteBuild) ? liteRoot : standardRoot;
}
