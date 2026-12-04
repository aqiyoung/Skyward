import 'package:skyward/ui/icons/app_glyphs.dart';
import 'package:skyward/ui/icons/glyph.dart';
import 'package:skyward/ui/shape.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The phone's settings lists lead every row with a white glyph on a coloured
/// tile. Existing rows keep their [AppGlyphs] mark; this is only the tile
/// colour that turns the same glyph into one of those tiles.
final Map<Glyph, Color> _glyphTileColors = {
  AppGlyphs.dashboard: const Color(0xFF1565C0),
  AppGlyphs.proxies: const Color(0xFF2E7D32),
  AppGlyphs.profiles: const Color(0xFFEF6C00),
  AppGlyphs.requests: const Color(0xFF3949AB),
  AppGlyphs.connections: const Color(0xFF0277BD),
  AppGlyphs.dns: const Color(0xFFC62828),
  AppGlyphs.resources: const Color(0xFF4527A0),
  AppGlyphs.logs: const Color(0xFF37474F),
  AppGlyphs.settings: const Color(0xFF455A64),
  AppGlyphs.account: const Color(0xFF00838F),
  AppGlyphs.search: const Color(0xFF6A1B9A),
  AppGlyphs.gavel: const Color(0xFF6D4C41),
  AppGlyphs.speed: const Color(0xFF00ACC1),
  AppGlyphs.code: const Color(0xFF1565C0),
  AppGlyphs.cpu: const Color(0xFF2E7D32),
  AppGlyphs.status: const Color(0xFF43A047),
  AppGlyphs.rules: const Color(0xFFEF6C00),
  AppGlyphs.info: const Color(0xFF0288D1),
  AppGlyphs.devices: const Color(0xFF5E35B1),
  AppGlyphs.filter: const Color(0xFF7B1FA2),
  AppGlyphs.sliders: const Color(0xFF00838F),
  AppGlyphs.customize: const Color(0xFF8E24AA),
  AppGlyphs.keyboard: const Color(0xFF546E7A),
  AppGlyphs.key: const Color(0xFFF9A825),
  AppGlyphs.wrench: const Color(0xFF6D4C41),
  AppGlyphs.broom: const Color(0xFFF4511E),
  AppGlyphs.block: const Color(0xFFD32F2F),
  AppGlyphs.shuffle: const Color(0xFFFF7043),
  AppGlyphs.importFile: const Color(0xFF1E88E5),
  AppGlyphs.export: const Color(0xFF00ACC1),
  AppGlyphs.cloudSync: const Color(0xFF3949AB),
  AppGlyphs.cloudDownload: const Color(0xFF26A69A),
  AppGlyphs.upload: const Color(0xFF7CB342),
  AppGlyphs.photos: const Color(0xFFEC407A),
  AppGlyphs.paste: const Color(0xFF8D6E63),
  AppGlyphs.qrCode: const Color(0xFF455A64),
  AppGlyphs.openExternal: const Color(0xFF757575),
};

Color? tileColorOf(Glyph glyph) => _glyphTileColors[glyph];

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

/// A 40 dp tile with the menu's colour behind a white mark, the way the
/// phone's own settings list gives every destination a coloured tile.
class MaterialMenuWell extends StatelessWidget {
  const MaterialMenuWell(
    this.tone, {
    super.key,
    this.side = 44,
    this.size = 26,
  });

  final MenuTone tone;
  final double side;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: side,
      height: side,
      decoration: ShapeDecoration(color: tone.color, shape: AppShape.md),
      child: Center(
        child: SvgPicture.asset(
          'assets/images/material_icons/${tone.asset}.svg',
          width: size,
          height: size,
          colorFilter: const ColorFilter.mode(
            Color(0xFFFFFFFF),
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
