import 'package:flutter/material.dart' show Theme;
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A menu mark from Google's Material Symbols set (Apache-2.0), drawn large
/// in the page's ink colour with no tile behind it, as on the icon gallery.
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
    MenuTone.proxies => 'route',
    MenuTone.config => 'tune',
    MenuTone.search => 'search',
    MenuTone.mine => 'person',
    MenuTone.requests => 'history',
    MenuTone.connections => 'hub',
    MenuTone.dns => 'dns',
    MenuTone.resources => 'resources',
    MenuTone.logs => 'list_alt',
    MenuTone.settings => 'settings',
    MenuTone.node => 'public',
    MenuTone.style => 'palette',
    MenuTone.sort => 'sort',
    MenuTone.layout => 'grid_view',
    MenuTone.size => 'format_size',
    MenuTone.iconStyle => 'image',
    MenuTone.hideTimeout => 'visibility_off',
    MenuTone.group => 'layers',
  };
}

class MaterialMenuIcon extends StatelessWidget {
  const MaterialMenuIcon(this.tone, {super.key, this.size = 24});

  final MenuTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/images/material_icons/${tone.asset}.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(
        Theme.of(context).colorScheme.onSurface,
        BlendMode.srcIn,
      ),
    );
  }
}

/// The leading slot a row gives its mark, with a large ink-coloured symbol.
class MaterialMenuWell extends StatelessWidget {
  const MaterialMenuWell(
    this.tone, {
    super.key,
    this.side = 40,
    this.size = 28,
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
