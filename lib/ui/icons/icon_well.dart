import 'package:skyward/ui/icons/glyph.dart';
import 'package:skyward/ui/icons/glyph_icon.dart';
import 'package:skyward/ui/icons/material_menu_icon.dart';
import 'package:skyward/ui/shape.dart';
import 'package:material_ui/material_ui.dart';

/// A row's leading mark: a thin line in its own colour, with no tile behind it.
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
    return Container(
      width: side,
      height: side,
      alignment: Alignment.center,
      decoration: ShapeDecoration(shape: shape),
      child: GlyphIcon(
        glyph,
        size: glyphSize,
        color: glyphColorOf(glyph) ?? colorScheme.onSurfaceVariant,
      ),
    );
  }
}
