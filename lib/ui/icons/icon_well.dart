import 'package:skyward/ui/icons/glyph.dart';
import 'package:skyward/ui/icons/glyph_icon.dart';
import 'package:skyward/ui/shape.dart';
import 'package:material_ui/material_ui.dart';

/// A row's leading mark: a large line symbol in the page's ink colour, with
/// no tile behind it, as in Google's icon gallery.
class IconWell extends StatelessWidget {
  const IconWell(
    this.glyph, {
    super.key,
    this.side = 40,
    this.glyphSize = 24,
    this.shape = AppShape.md,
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
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
