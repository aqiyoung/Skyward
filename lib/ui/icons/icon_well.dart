import 'package:skyward/ui/icons/glyph.dart';
import 'package:skyward/ui/icons/glyph_icon.dart';
import 'package:skyward/ui/icons/material_menu_icon.dart';
import 'package:skyward/ui/shape.dart';
import 'package:material_ui/material_ui.dart';

/// A row's leading glyph on the coloured tile the phone's settings lists use.
///
/// The 28 dp square keeps every row on one rhythm. When the glyph has a tile
/// colour the square is painted and the mark turns white; otherwise it stays
/// an unpainted spacer with the neutral mark it had before.
class IconWell extends StatelessWidget {
  /// A 28 dp square holds a 17 dp glyph: the size Clash's row sets its symbol
  /// at, and large enough that a 1.5 dp stroke keeps its weight.
  const IconWell(
    this.glyph, {
    super.key,
    this.side = 28,
    this.glyphSize = 17,
    this.shape = AppShape.sm,
  });

  final Glyph glyph;
  final double side;
  final double glyphSize;

  /// A 40 dp well takes [AppShape.md], as the about page's links set it.
  final ShapeBorder shape;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tile = tileColorOf(glyph);
    return Container(
      width: side,
      height: side,
      alignment: Alignment.center,
      decoration: ShapeDecoration(color: tile, shape: shape),
      child: GlyphIcon(
        glyph,
        size: glyphSize,
        color: tile == null
            ? colorScheme.onSurfaceVariant
            : const Color(0xFFFFFFFF),
      ),
    );
  }
}
