import 'dart:ui' show ImageFilter;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/lite/lite_dashboard.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/state.dart';
import 'package:skyward/ui/navigator.dart';
import 'package:skyward/views/profiles/profiles.dart';
import 'package:skyward/views/proxies/proxies.dart';
import 'package:skyward/views/tools.dart';

class LiteRoot extends ConsumerStatefulWidget {
  const LiteRoot({super.key});

  @override
  ConsumerState<LiteRoot> createState() => _LiteRootState();
}

class _LiteRootState extends ConsumerState<LiteRoot> {
  int _selectedIndex = 0;
  bool _connectionBusy = false;

  void _navigateTo(int index) {
    if (index < 0 || index > 2 || index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
  }

  Future<void> _toggleProxy() async {
    if (_connectionBusy) return;
    setState(() => _connectionBusy = true);
    try {
      await ref
          .read(setupActionProvider.notifier)
          .setRunning(!ref.read(proxyStateProvider).isStart);
    } finally {
      if (mounted) setState(() => _connectionBusy = false);
    }
  }

  Future<void> _openSubscriptions() async {
    await BaseNavigator.push<void>(context, const ProfilesView());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LiteHomeColors.background,
      body: Stack(
        children: [
          const Positioned.fill(child: _LiteRootBackdrop()),
          Positioned.fill(
            bottom: 102,
            child: IndexedStack(
              index: _selectedIndex,
              children: [
                LiteDashboardView(
                  onNavigate: _navigateTo,
                  onOpenSubscriptions: _openSubscriptions,
                  onToggleProxy: _toggleProxy,
                  connectionBusy: _connectionBusy,
                ),
                const ProxiesView(),
                const ToolsView(label: PageLabel.mine, liteAndroid: true),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _LiteDock(
              selectedIndex: _selectedIndex,
              onSelected: _navigateTo,
            ),
          ),
        ],
      ),
    );
  }
}

class _LiteRootBackdrop extends StatelessWidget {
  const _LiteRootBackdrop();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFCFBFA),
                Color(0xFFF7F3F1),
                Color(0xFFF2F3F4),
              ],
            ),
          ),
          child: SizedBox.expand(),
        ),
        Positioned(
          top: -105,
          right: -92,
          child: _GlowOrb(
            size: 280,
            color: LiteHomeColors.orange.withOpacity(.12),
          ),
        ),
        Positioned(
          top: 365,
          left: -145,
          child: _GlowOrb(
            size: 300,
            color: const Color(0xFFDFE9F0).withOpacity(.42),
          ),
        ),
        Positioned(
          bottom: 30,
          right: -120,
          child: _GlowOrb(
            size: 250,
            color: LiteHomeColors.accent.withOpacity(.08),
          ),
        ),
      ],
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 34, sigmaY: 34),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withOpacity(.06), Colors.transparent],
            stops: const [0, .55, 1],
          ),
        ),
      ),
    );
  }
}

class _LiteDock extends StatelessWidget {
  const _LiteDock({required this.selectedIndex, required this.onSelected});

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _icons = [
    Icons.power_settings_new_rounded,
    Icons.hub_rounded,
    Icons.settings_rounded,
  ];
  static const _labels = ['代理', '节点', '设置'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(18, 0, 18, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            height: 68,
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.70),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: Colors.white.withOpacity(.92),
                width: 1.1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF614E47).withOpacity(.12),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                for (var index = 0; index < _labels.length; index++)
                  Expanded(
                    child: _LiteDockItem(
                      icon: _icons[index],
                      label: _labels[index],
                      selected: selectedIndex == index,
                      onTap: () => onSelected(index),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LiteDockItem extends StatelessWidget {
  const _LiteDockItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(21),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: BoxDecoration(
            color: selected
                ? LiteHomeColors.accent.withOpacity(.10)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(21),
          ),
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 22,
                color: selected ? LiteHomeColors.accent : LiteHomeColors.muted,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? LiteHomeColors.accent : LiteHomeColors.muted,
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
