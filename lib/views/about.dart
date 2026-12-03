import 'dart:async';

import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/state.dart';
import 'package:skyward/ui/icons/icons.dart';
import 'package:skyward/ui/ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'disclaimer.dart';
import 'privacy_policy.dart';

class AboutView extends ConsumerStatefulWidget {
  const AboutView({super.key});

  @override
  ConsumerState<AboutView> createState() => _AboutViewState();
}

class _AboutViewState extends ConsumerState<AboutView> {
  Widget _buildLinkItem({
    required Glyph glyph,
    required String title,
    required String url,
    required String label,
  }) {
    return ListItem(
      leading: IconWell(glyph, side: 40, glyphSize: 20, shape: AppShape.md),
      title: Text(title),
      subtitle: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: const GlyphIcon(AppGlyphs.openExternal),
      onTap: () {
        dialogs.openUrl(url);
      },
    );
  }

  Widget _buildLogoLinkItem({
    required String asset,
    required String title,
    required String url,
    required String label,
    double size = 36,
  }) {
    return ListItem(
      // Do not clip the logo to a rounded square: the FlClash mark's
      // top bar reaches into the image's top-right corner, and a 16 dp
      // corner on a small box cuts that tip off. The mark already has
      // its own rounded ends and a transparent background, so it is
      // shown unclipped.
      leading: SizedBox.square(
        dimension: size,
        child: Image.asset(asset, fit: BoxFit.contain),
      ),
      title: Text(title),
      subtitle: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: const GlyphIcon(AppGlyphs.openExternal),
      onTap: () {
        dialogs.openUrl(url);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    // The Rust build ships a from-scratch Rust core, not mihomo: its
    // description and credits must not name ClashMeta. Same package-name
    // check the update flow uses to keep Go tags off a Rust app.
    final isRustCore =
        globalState.hasPackageInfo &&
        globalState.packageInfo.packageName.endsWith('.rust');
    // A pushed page reached from Settings: it carries a back button, so it
    // keeps the ordinary inline bar title beside that button (← 关于 Skyward)
    // rather than the tabs' fixed large title. A large title here would only
    // burn the strip above the bar and overlap the leading.
    final body = ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16).copyWith(
        top: context.contentTopPadding,
        bottom: 32 + context.bottomInset,
      ),
      children: [
        _AboutHero(
          isRustCore: isRustCore,
          onEnterDeveloperMode: () {
            ref
                .read(appSettingProvider.notifier)
                .update((state) => state.copyWith(developerMode: true));
            context.showNotifier(
              appLocalizations.developerModeEnableTip,
              level: MessageLevel.success,
            );
          },
        ),
        const SizedBox(height: 8),
        // No headings over any of the cards: the rows say what they are, and
        // a label above two of them only said it twice. The update check is
        // not here either -- it belongs to the row that names the build, on
        // the tools tab, so this page is only what the build is and what it
        // stands on.
        generateSection(
          items: [
            _buildLinkItem(
              glyph: AppGlyphs.code,
              title: appLocalizations.project,
              url: 'https://github.com/$repository',
              label: 'github.com/$repository',
            ),
            _buildLinkItem(
              glyph: AppGlyphs.cpu,
              title: appLocalizations.core,
              // Link the repository root so this follows the default branch
              // instead of naming a branch that can be renamed or removed.
              url: 'https://github.com/$coreRepository',
              label: 'github.com/$coreRepository',
            ),
            _buildLinkItem(
              glyph: AppGlyphs.gavel,
              title: appLocalizations.disclaimerLicenseTitle,
              url: 'https://github.com/$repository/blob/main/LICENSE',
              label: 'GPL-3.0',
            ),
            // The terms are a page of their own, reached from this row: read
            // here in full, they were a scroll few ever finished.
            ListItem.open(
              leading: const IconWell(
                AppGlyphs.rules,
                side: 40,
                glyphSize: 20,
                shape: AppShape.md,
              ),
              title: Text(appLocalizations.disclaimer),
              widget: const DisclaimerView(),
            ),
            ListItem.open(
              leading: const IconWell(
                AppGlyphs.info,
                side: 40,
                glyphSize: 20,
                shape: AppShape.md,
              ),
              title: Text(appLocalizations.privacyPolicy),
              widget: const PrivacyPolicyView(),
            ),
          ],
        ),
        generateSection(
          title: appLocalizations.acknowledgments,
          items: [
            // One credit, one tap target: the upstream mark itself carries the
            // link, so the section stays a single quiet line at the bottom.
            _buildLogoLinkItem(
              asset: 'assets/images/avatar/flclash.png',
              title: 'FlClash',
              size: 44,
              url: 'https://github.com/concord-net/FlClash',
              label: 'github.com/concord-net/FlClash',
            ),
          ],
        ),
      ],
    );
    return CommonScaffold(
      rowSeparators: false,
      title: '${appLocalizations.about} $appName',
      body: body,
    );
  }
}

class _AboutHero extends StatelessWidget {
  final bool isRustCore;
  final VoidCallback onEnterDeveloperMode;

  const _AboutHero({
    required this.isRustCore,
    required this.onEnterDeveloperMode,
  });

  static const _logoSize = 96.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appLocalizations = context.appLocalizations;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        children: [
          _DeveloperModeDetector(
            onEnterDeveloperMode: onEnterDeveloperMode,
            // The icon carries its own tile, so it is the hero itself: no
            // card behind it to show as a rim around its corners.
            child: ClipPath(
              clipper: ShapeBorderClipper(
                shape: AppShape.all(AppCorner.fit(_logoSize)),
              ),
              child: Image.asset(
                'assets/images/icon.png',
                width: _logoSize,
                height: _logoSize,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            appName,
            style: AppTextStyle.title2.of(context, emphasized: true),
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Text(
              isRustCore ? appLocalizations.descRust : appLocalizations.desc,
              textAlign: TextAlign.center,
              style: AppTextStyle.subheadline
                  .of(context)
                  .copyWith(color: colorScheme.onSurfaceVariant, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _DeveloperModeDetector extends StatefulWidget {
  final Widget child;
  final VoidCallback onEnterDeveloperMode;

  const _DeveloperModeDetector({
    required this.child,
    required this.onEnterDeveloperMode,
  });

  @override
  State<_DeveloperModeDetector> createState() => _DeveloperModeDetectorState();
}

class _DeveloperModeDetectorState extends State<_DeveloperModeDetector> {
  int _counter = 0;
  Timer? _timer;

  void _handleTap() {
    _counter++;
    if (_counter >= 5) {
      widget.onEnterDeveloperMode();
      _resetCounter();
    } else {
      _timer?.cancel();
      _timer = Timer(const Duration(seconds: 1), _resetCounter);
    }
  }

  void _resetCounter() {
    _counter = 0;
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: _handleTap, child: widget.child);
  }
}
