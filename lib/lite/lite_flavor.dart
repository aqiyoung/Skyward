import 'package:flutter/widgets.dart';

const bool isSkywardLiteBuild = bool.fromEnvironment('SKYWARD_LITE');

Widget applicationRootForBuild({
  required Widget standardRoot,
  required Widget liteRoot,
  bool? liteBuild,
}) {
  return (liteBuild ?? isSkywardLiteBuild) ? liteRoot : standardRoot;
}
