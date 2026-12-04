import 'package:skyward/ui/icons/glyph.dart';
import 'package:skyward/ui/icons/glyph_icon.dart';
import 'package:skyward/ui/shape.dart';
import 'package:material_ui/material_ui.dart';

/// A row's leading mark: a thin line in the theme's colour, with no well or
/// tile behind it, as an iOS 27 list leads its rows.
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
    return Container(
      width: side,
      height: side,
      alignment: Alignment.center,
      decoration: ShapeDecoration(shape: shape),
      child: GlyphIcon(
        glyph,
        size: glyphSize,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
