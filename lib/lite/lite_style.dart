import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/providers/providers.dart';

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
      isDark ? const Color(0xFF35454B) : const Color(0xFFDCD7D5);
  Color get accent => const Color(0xFFF04B28);
  Color get accentInk => const Color(0xFFE23425);
  Color get accentSoft =>
      isDark ? const Color(0xFF3A2825) : const Color(0xFFFFEEE8);
  Color get good => const Color(0xFF17894D);
  Color get warning => const Color(0xFFB67B19);
  Color get dock => isDark ? const Color(0xE91A252C) : const Color(0xDFFFFFFF);
  Color get heroStart => const Color(0xFF12232B);
  Color get heroEnd => const Color(0xFF1B3936);
}

String liteCopy(BuildContext context, String english, String chinese) {
  return Localizations.localeOf(context).languageCode == 'zh'
      ? chinese
      : english;
}

/// The softly lit atmosphere shared by the Lite tabs and pushed settings pages.
class LiteAtmosphere extends StatelessWidget {
  const LiteAtmosphere({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: palette.isDark
                  ? const [
                      Color(0xFF10171D),
                      Color(0xFF151E24),
                      Color(0xFF0D1319),
                    ]
                  : const [
                      Color(0xFFFCFBFA),
                      Color(0xFFF7F3F1),
                      Color(0xFFF1F3F4),
                    ],
            ),
          ),
        ),
        Positioned(
          top: -120,
          right: -108,
          child: _LiteGlowOrb(
            size: 310,
            color: palette.accent.withOpacity(palette.isDark ? .20 : .14),
          ),
        ),
        Positioned(
          top: 310,
          left: -150,
          child: _LiteGlowOrb(
            size: 330,
            color:
                (palette.isDark
                        ? const Color(0xFF466E82)
                        : const Color(0xFFDFE9F0))
                    .withOpacity(palette.isDark ? .20 : .46),
          ),
        ),
        Positioned(
          bottom: 8,
          right: -125,
          child: _LiteGlowOrb(
            size: 270,
            color:
                (palette.isDark
                        ? const Color(0xFF9B573E)
                        : const Color(0xFFF04B28))
                    .withOpacity(palette.isDark ? .14 : .09),
          ),
        ),
      ],
    );
  }
}

class _LiteGlowOrb extends StatelessWidget {
  const _LiteGlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 36, sigmaY: 36),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withOpacity(.08), Colors.transparent],
            stops: const [0, .55, 1],
          ),
        ),
      ),
    );
  }
}

class LitePanel extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = LitePalette.of(context);
    final glassMode = ref.watch(
      themeSettingProvider.select((state) => state.liquidGlass),
    );
    final blur = switch (glassMode) {
      LiquidGlassMode.none => 0.0,
      LiquidGlassMode.standard => 15.0,
      LiquidGlassMode.ultra => 25.0,
    };
    final opacity = switch (glassMode) {
      LiquidGlassMode.none => 1.0,
      LiquidGlassMode.standard => palette.isDark ? .80 : .62,
      LiquidGlassMode.ultra => palette.isDark ? .68 : .48,
    };
    final fill = color ?? palette.surface;
    final gradient = glassMode == LiquidGlassMode.none
        ? null
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withOpacity(palette.isDark ? .13 : .88),
              fill.withOpacity(opacity),
              (palette.isDark
                      ? const Color(0xFF89989A)
                      : const Color(0xFFFFF2EC))
                  .withOpacity(palette.isDark ? .06 : .42),
            ],
            stops: const [0, .42, 1],
          );
    Widget surface = Container(
      decoration: BoxDecoration(
        color: gradient == null ? fill : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: palette.isDark
              ? Colors.white.withOpacity(
                  glassMode == LiquidGlassMode.none ? .12 : .22,
                )
              : Colors.white.withOpacity(
                  glassMode == LiquidGlassMode.none ? .7 : .96,
                ),
          width: 1.15,
        ),
        boxShadow: [
          BoxShadow(
            color: palette.isDark
                ? Colors.black.withOpacity(.25)
                : const Color(0xFF614E47).withOpacity(.12),
            blurRadius: glassMode == LiquidGlassMode.ultra ? 28 : 21,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(padding: padding, child: child),
          Positioned(
            top: 0,
            left: radius * .7,
            right: radius * .7,
            child: IgnorePointer(
              child: Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.white.withOpacity(palette.isDark ? .34 : .98),
                      Colors.white.withOpacity(palette.isDark ? .14 : .64),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
    if (blur > 0) {
      surface = BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: surface,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: surface,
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

class LiteSubpageScaffold extends StatelessWidget {
  const LiteSubpageScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.body,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget body;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Scaffold(
      backgroundColor: palette.page,
      body: Stack(
        children: [
          const Positioned.fill(child: LiteAtmosphere()),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 6, 18, 12),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: liteCopy(context, 'Back', '返回'),
                        onPressed: () => Navigator.of(context).maybePop(),
                        style: IconButton.styleFrom(
                          foregroundColor: palette.text,
                          backgroundColor: palette.surface.withOpacity(.68),
                          minimumSize: const Size(42, 42),
                          shape: const CircleBorder(),
                        ),
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: palette.accentSoft,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: Colors.white.withOpacity(.72),
                          ),
                        ),
                        child: Icon(icon, color: palette.accent, size: 21),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SKYWARD LITE',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: palette.muted,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.3,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: palette.text,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -.3,
                                  ),
                            ),
                            Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: palette.muted),
                            ),
                          ],
                        ),
                      ),
                      if (trailing != null) ...[
                        const SizedBox(width: 8),
                        trailing!,
                      ],
                    ],
                  ),
                ),
                Expanded(child: body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LiteGlassSection extends StatelessWidget {
  const LiteGlassSection({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.footer,
    this.trailing,
    this.padding = const EdgeInsets.fromLTRB(10, 8, 10, 8),
  });

  final String title;
  final String? subtitle;
  final String? footer;
  final Widget child;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 3, 4, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: palette.text,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 3),
                        Text(
                          subtitle!,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: palette.muted, height: 1.25),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) ...[const SizedBox(width: 8), trailing!],
              ],
            ),
          ),
          LitePanel(
            padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
            child: Material(color: Colors.transparent, child: child),
          ),
          if (footer != null) ...[
            const SizedBox(height: 7),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                footer!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: palette.muted,
                  fontSize: 11,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class LiteActionRow extends StatelessWidget {
  const LiteActionRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 11),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: palette.accentSoft,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: Colors.white.withOpacity(.55)),
            ),
            child: Icon(icon, color: palette.accent, size: 21),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: palette.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle!,
                    style: TextStyle(color: palette.muted, fontSize: 11),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null)
            trailing!
          else if (onTap != null)
            Icon(Icons.chevron_right_rounded, color: palette.muted, size: 24),
        ],
      ),
    );
    if (onTap == null) return row;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: row,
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
        border: Border.all(color: color.withOpacity(.15)),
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
