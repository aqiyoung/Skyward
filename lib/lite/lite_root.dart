import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/lite/lite_dashboard.dart';
import 'package:skyward/lite/lite_groups.dart';
import 'package:skyward/lite/lite_settings.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/lite/lite_subscriptions.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/ui/navigator.dart';

class LiteRoot extends ConsumerStatefulWidget {
  const LiteRoot({super.key});

  @override
  ConsumerState<LiteRoot> createState() => _LiteRootState();
}

class _LiteRootState extends ConsumerState<LiteRoot> {
  int _selectedIndex = 0;
  bool _connectionBusy = false;
  bool _contentScrolled = false;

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
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification.metrics.axis == Axis.vertical) {
                  final scrolled = notification.metrics.pixels > 20;
                  if (scrolled != _contentScrolled) {
                    setState(() => _contentScrolled = scrolled);
                  }
                }
                return false;
              },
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
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _LiteDock(
              selectedIndex: _selectedIndex,
              contentScrolled: _contentScrolled,
              onSelected: _navigateTo,
            ),
          ),
        ],
      ),
    );
  }
}

class _LiteDock extends ConsumerWidget {
  const _LiteDock({
    required this.selectedIndex,
    required this.contentScrolled,
    required this.onSelected,
  });

  final int selectedIndex;
  final bool contentScrolled;
  final ValueChanged<int> onSelected;

  static const _icons = [
    Icons.power_settings_new_rounded,
    Icons.hub_rounded,
    Icons.settings_rounded,
  ];
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = LitePalette.of(context);
    final labels = [
      liteCopy(context, 'Proxy', '代理'),
      liteCopy(context, 'Nodes', '节点'),
      liteCopy(context, 'Settings', '设置'),
    ];
    final scale = ref.watch(
      themeSettingProvider.select((state) => state.dockScale),
    );
    final hideLabelOnScroll = ref.watch(
      themeSettingProvider.select((state) => state.dockHideLabelOnScroll),
    );
    final style = ref.watch(
      appSettingProvider.select((state) => state.navigationBarStyle),
    );
    final hideLabels = hideLabelOnScroll && contentScrolled;
    final isDocked = style == NavigationBarStyle.docked;
    final isCapsule = style == NavigationBarStyle.capsule;
    final horizontal = isDocked ? 0.0 : 18.0;
    final dock = LitePanel(
      padding: EdgeInsets.symmetric(horizontal: 7 * scale, vertical: 6 * scale),
      radius: isDocked ? 22 : (isCapsule ? 38 : 28),
      child: SizedBox(
        height: 66 * scale,
        child: Row(
          children: [
            for (var index = 0; index < labels.length; index++)
              Expanded(
                child: _LiteDockItem(
                  icon: _icons[index],
                  label: labels[index],
                  selected: selectedIndex == index,
                  showLabel: !hideLabels,
                  scale: scale,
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
      minimum: EdgeInsets.fromLTRB(horizontal, 0, horizontal, 8),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isCapsule ? 330 * scale : double.infinity,
          ),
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
    required this.showLabel,
    required this.scale,
    required this.palette,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool showLabel;
  final double scale;
  final LitePalette palette;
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
                ? palette.accent.withOpacity(palette.isDark ? .18 : .12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(21),
          ),
          padding: EdgeInsets.symmetric(vertical: 5 * scale),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 22 * scale,
                color: selected ? palette.accent : palette.muted,
              ),
              if (showLabel) ...[
                SizedBox(height: 3 * scale),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected ? palette.accent : palette.muted,
                    fontSize: 10 * scale,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
