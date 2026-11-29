import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

class LitePalette {
  const LitePalette._(this.isDark);

  factory LitePalette.of(BuildContext context) =>
      LitePalette._(Theme.of(context).brightness == Brightness.dark);

  final bool isDark;

  Color get page => isDark ? const Color(0xFF0C1218) : const Color(0xFFF8F5F4);
  Color get surface => isDark ? const Color(0xFF151E25) : Colors.white;
  Color get surfaceRaised =>
      isDark ? const Color(0xFF1B272E) : const Color(0xFFFDFBFA);
  Color get text => isDark ? const Color(0xFFF0F6F4) : const Color(0xFF2B2828);
  Color get muted => isDark ? const Color(0xFF93A5A8) : const Color(0xFF797273);
  Color get border =>
      isDark ? const Color(0xFF29363B) : const Color(0xFFDCD7D5);
  Color get accent => const Color(0xFFF04B28);
  Color get accentInk => const Color(0xFFE23425);
  Color get accentSoft =>
      isDark ? const Color(0xFF3A2825) : const Color(0xFFFFEEE8);
  Color get good => const Color(0xFF17894D);
  Color get warning => const Color(0xFFB67B19);
  Color get dock => isDark ? const Color(0xF2182229) : const Color(0xEFFFFFFF);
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
    final fill = color == null
        ? Colors.white.withOpacity(palette.isDark ? .88 : .62)
        : color!.withOpacity(palette.isDark ? .92 : .70);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: palette.isDark
                  ? palette.border
                  : Colors.white.withOpacity(.92),
              width: 1.1,
            ),
            boxShadow: palette.isDark
                ? const []
                : [
                    BoxShadow(
                      color: const Color(0xFF614E47).withOpacity(.10),
                      blurRadius: 22,
                      offset: const Offset(0, 8),
                    ),
                  ],
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/icon.png',
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 48,
                height: 48,
                color: Colors.white,
                alignment: Alignment.center,
                child: Icon(
                  Icons.route_rounded,
                  color: palette.accent,
                  size: 25,
                ),
              ),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eyebrow.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: palette.muted,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.15,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: palette.text,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -.5,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: palette.muted,
                      height: 1.25,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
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
                foregroundColor: palette.accentInk,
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
