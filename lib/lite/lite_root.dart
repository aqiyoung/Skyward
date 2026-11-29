import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/providers/providers.dart';
import 'package:skyward/state.dart';

import 'lite_dashboard.dart';
import 'lite_groups.dart';
import 'lite_settings.dart';
import 'lite_style.dart';
import 'lite_subscriptions.dart';

class LiteRoot extends ConsumerStatefulWidget {
  const LiteRoot({super.key});

  @override
  ConsumerState<LiteRoot> createState() => _LiteRootState();
}

class _LiteRootState extends ConsumerState<LiteRoot> {
  int _selectedIndex = 0;
  bool _connectionBusy = false;

  void _navigateTo(int index) {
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

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final currentTheme = Theme.of(context);
    return Theme(
      data: currentTheme.copyWith(
        scaffoldBackgroundColor: palette.page,
        colorScheme: currentTheme.colorScheme.copyWith(
          primary: palette.accent,
          secondary: palette.accent,
          surface: palette.surface,
        ),
      ),
      child: Scaffold(
        extendBody: true,
        backgroundColor: palette.page,
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            LiteDashboardView(
              onNavigate: _navigateTo,
              onToggleProxy: _toggleProxy,
              connectionBusy: _connectionBusy,
            ),
            LiteGroupsView(onNavigate: _navigateTo),
            const LiteSubscriptionsView(),
            const LiteSettingsView(),
          ],
        ),
        bottomNavigationBar: _LiteDock(
          selectedIndex: _selectedIndex,
          onSelected: _navigateTo,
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
    Icons.dashboard_rounded,
    Icons.hub_rounded,
    Icons.data_usage_rounded,
    Icons.tune_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final labels = [
      liteCopy(context, 'Home', '概览'),
      liteCopy(context, 'Groups', '策略组'),
      liteCopy(context, 'Plans', '订阅'),
      liteCopy(context, 'Settings', '设置'),
    ];
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(18, 0, 18, 12),
      child: Container(
        height: 66,
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
        decoration: BoxDecoration(
          color: palette.dock,
          borderRadius: BorderRadius.circular(27),
          border: Border.all(color: palette.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(palette.isDark ? .18 : .08),
              blurRadius: 24,
              offset: const Offset(0, 9),
            ),
          ],
        ),
        child: Row(
          children: [
            for (var index = 0; index < labels.length; index++)
              Expanded(
                child: _LiteDockItem(
                  icon: _icons[index],
                  label: labels[index],
                  selected: selectedIndex == index,
                  onTap: () => onSelected(index),
                ),
              ),
          ],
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
    final palette = LitePalette.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(21),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: BoxDecoration(
            color: selected ? palette.accentSoft : Colors.transparent,
            borderRadius: BorderRadius.circular(21),
          ),
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color: selected ? palette.text : palette.muted,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? palette.text : palette.muted,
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
