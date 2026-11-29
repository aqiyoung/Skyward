import 'package:flutter/material.dart';

class LitePalette {
  const LitePalette._(this.isDark);

  factory LitePalette.of(BuildContext context) =>
      LitePalette._(Theme.of(context).brightness == Brightness.dark);

  final bool isDark;

  Color get page => isDark ? const Color(0xFF0C1218) : const Color(0xFFF3F6F6);
  Color get surface => isDark ? const Color(0xFF151E25) : Colors.white;
  Color get surfaceRaised =>
      isDark ? const Color(0xFF1B272E) : const Color(0xFFEAF1EF);
  Color get text => isDark ? const Color(0xFFF0F6F4) : const Color(0xFF13221F);
  Color get muted => isDark ? const Color(0xFF93A5A8) : const Color(0xFF71817D);
  Color get border => isDark ? const Color(0xFF29363B) : const Color(0xFFE1E9E6);
  Color get accent => const Color(0xFF72E6B6);
  Color get accentInk => const Color(0xFF10231D);
  Color get accentSoft => isDark
      ? const Color(0xFF203D34)
      : const Color(0xFFDDF7EB);
  Color get good => const Color(0xFF79E5B5);
  Color get warning => const Color(0xFFF3C780);
  Color get dock => isDark
      ? const Color(0xF2182229)
      : const Color(0xF7FFFFFF);
  Color get heroStart => const Color(0xFF12232B);
  Color get heroEnd => const Color(0xFF1B3936);
}

String liteCopy(BuildContext context, String english, String chinese) {
  return Localizations.localeOf(context).languageCode == 'zh'
      ? chinese
      : english;
}

class LitePanel extends StatelessWidget {
  const LitePanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.color,
    this.radius = 24,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Container(
      decoration: BoxDecoration(
        color: color ?? palette.surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: palette.border),
        boxShadow: palette.isDark
            ? const []
            : [
                BoxShadow(
                  color: const Color(0xFF173B33).withOpacity(.045),
                  blurRadius: 18,
                  offset: const Offset(0, 7),
                ),
              ],
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class LitePageHeading extends StatelessWidget {
  const LitePageHeading({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eyebrow.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: palette.muted,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: palette.text,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -.5,
                  ),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 8),
                trailing!,
              ],
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 7),
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: palette.muted,
                height: 1.35,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class LiteSectionTitle extends StatelessWidget {
  const LiteSectionTitle({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 8, 2, 11),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: palette.text,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: palette.muted,
                visualDensity: VisualDensity.compact,
              ),
              child: Text(actionLabel!),
            ),
        ],
      ),
    );
  }
}

class LiteStatusPill extends StatelessWidget {
  const LiteStatusPill({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withOpacity(.13),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: .6,
            ),
          ),
        ],
      ),
    );
  }
}

String liteFormatBytes(int bytes) {
  if (bytes <= 0) return '0 B';
  const units = ['B', 'KB', 'MB', 'GB', 'TB'];
  var value = bytes.toDouble();
  var index = 0;
  while (value >= 1024 && index < units.length - 1) {
    value /= 1024;
    index++;
  }
  final digits = value >= 100 || index == 0 ? 0 : 1;
  return '${value.toStringAsFixed(digits)} ${units[index]}';
}
