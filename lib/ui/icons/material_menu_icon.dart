import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A menu mark from Google's Material Symbols set, tinted to its own colour.
///
/// The set is Apache-2.0; the SVGs are kept in the app so a menu row carries no
/// font dependency. Colour is applied at paint time, so one asset serves both
/// themes and the row keeps a single accent rather than a picture.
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

  Color get color => switch (this) {
    MenuTone.dashboard => const Color(0xFF1565C0),
    MenuTone.proxies => const Color(0xFF2E7D32),
    MenuTone.config => const Color(0xFFEF6C00),
    MenuTone.search => const Color(0xFF6A1B9A),
    MenuTone.mine => const Color(0xFF00838F),
    MenuTone.requests => const Color(0xFF3949AB),
    MenuTone.connections => const Color(0xFF0277BD),
    MenuTone.dns => const Color(0xFFC62828),
    MenuTone.resources => const Color(0xFF4527A0),
    MenuTone.logs => const Color(0xFF37474F),
    MenuTone.settings => const Color(0xFF455A64),
    MenuTone.node => const Color(0xFF7B1FA2),
    MenuTone.style => const Color(0xFF8E24AA),
    MenuTone.sort => const Color(0xFF1E88E5),
    MenuTone.layout => const Color(0xFF43A047),
    MenuTone.size => const Color(0xFFFB8C00),
    MenuTone.iconStyle => const Color(0xFFF4511E),
    MenuTone.hideTimeout => const Color(0xFF757575),
    MenuTone.group => const Color(0xFF5E35B1),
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
      colorFilter: ColorFilter.mode(tone.color, BlendMode.srcIn),
    );
  }
}

/// The same 28 dp leading slot [IconWell] gives a row, for menus that use a
/// coloured Material mark instead of the app's line glyph.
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
