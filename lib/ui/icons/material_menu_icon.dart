import 'package:flutter/material.dart' show Theme;
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A menu mark from Google's Material Symbols set (Apache-2.0), tinted with
/// the app's theme colour. One thin line per mark, no tile behind it, the way
/// an iOS 27 list leads its rows.
enum MenuTone {
  dashboard,
  proxies,
  config,
  search,
  mine,
  requests,
  connections,
  dns,
  resources,
  logs,
  settings,
  node,
  style,
  sort,
  layout,
  size,
  iconStyle,
  hideTimeout,
  group,
}

extension MenuToneStyle on MenuTone {
  String get asset => switch (this) {
    MenuTone.dashboard => 'dashboard',
    MenuTone.proxies => 'globe',
    MenuTone.config => 'description',
    MenuTone.search => 'search',
    MenuTone.mine => 'person',
    MenuTone.requests => 'schedule',
    MenuTone.connections => 'monitoring',
    MenuTone.dns => 'dns',
    MenuTone.resources => 'resources',
    MenuTone.logs => 'logs',
    MenuTone.settings => 'settings',
    MenuTone.node => 'public',
    MenuTone.style => 'palette',
    MenuTone.sort => 'sort',
    MenuTone.layout => 'grid_view',
    MenuTone.size => 'text_fields',
    MenuTone.iconStyle => 'image',
    MenuTone.hideTimeout => 'visibility_off',
    MenuTone.group => 'layers',
  };
}

class MaterialMenuIcon extends StatelessWidget {
  const MaterialMenuIcon(this.tone, {super.key, this.size = 20});

  final MenuTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/images/material_icons/${tone.asset}.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(
        Theme.of(context).colorScheme.primary,
        BlendMode.srcIn,
      ),
    );
  }
}

/// The same leading slot [IconWell] gives a row, with a themed Material mark.
class MaterialMenuWell extends StatelessWidget {
  const MaterialMenuWell(
    this.tone, {
    super.key,
    this.side = 28,
    this.size = 17,
  });

  final MenuTone tone;
  final double side;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: side,
      child: Center(child: MaterialMenuIcon(tone, size: size)),
    );
  }
}
