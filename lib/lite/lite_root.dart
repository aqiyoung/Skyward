import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/lite/lite_dashboard.dart';
import 'package:skyward/lite/lite_groups.dart';
import 'package:skyward/lite/lite_settings.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/lite/lite_subscriptions.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/ui/navigator.dart';
import 'package:skyward/ui/shape.dart';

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
    await BaseNavigator.push<void>(context, const LiteSubscriptionsView());
  }

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    return Scaffold(
      backgroundColor: palette.page,
      body: Stack(
        children: [
          const Positioned.fill(child: LiteAtmosphere()),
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
                LiteGroupsView(onOpenSubscriptions: _openSubscriptions),
                const LiteSettingsView(),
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

class _LiteDock extends StatelessWidget {
  const _LiteDock({required this.selectedIndex, required this.onSelected});

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _icons = [
    Icons.power_settings_new_rounded,
    Icons.hub_rounded,
    Icons.settings_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final labels = [
      liteCopy(context, 'Proxy', '代理'),
      liteCopy(context, 'Nodes', '节点'),
      liteCopy(context, 'Settings', '设置'),
    ];
    final dock = LitePanel(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      radius: 36,
      blurSigma: 16,
      child: SizedBox(
        height: 68,
        child: Row(
          children: [
            for (var index = 0; index < labels.length; index++)
              Expanded(
                child: _LiteDockItem(
                  icon: _icons[index],
                  label: labels[index],
                  selected: selectedIndex == index,
                  palette: palette,
                  onTap: () => onSelected(index),
                ),
              ),
          ],
        ),
      ),
    );
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(18, 0, 18, 10),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: dock,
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
    required this.palette,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final LitePalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final shape = AppShape.all(25).copyWith(
      side: BorderSide(
        color: Colors.white.withOpacity(palette.isDark ? .20 : .94),
      ),
    );
    return Material(
      color: Colors.transparent,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: ShapeDecoration(
            shape: shape,
            gradient: selected
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: palette.isDark
                        ? [
                            const Color(0xFF33464D).withOpacity(.96),
                            palette.accent.withOpacity(.18),
                            const Color(0xFF1D292F).withOpacity(.92),
                          ]
                        : [
                            Colors.white.withOpacity(.98),
                            const Color(0xFFFFF2EC).withOpacity(.94),
                            palette.accent.withOpacity(.10),
                          ],
                  )
                : null,
            color: selected ? null : Colors.transparent,
            shadows: selected
                ? [
                    BoxShadow(
                      color: palette.accent.withOpacity(.14),
                      blurRadius: 14,
                      offset: const Offset(0, 3),
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(
                        palette.isDark ? .16 : .04,
                      ),
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : const [],
          ),
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 22,
                color: selected ? palette.accent : palette.muted,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? palette.accent : palette.muted,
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
