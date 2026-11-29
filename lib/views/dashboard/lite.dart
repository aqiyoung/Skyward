import 'dart:math' as math;

import 'package:skyward/common/common.dart';
import 'package:skyward/views/dashboard/layout.dart';
import 'package:skyward/views/dashboard/large_title.dart';
import 'package:skyward/views/dashboard/style.dart';
import 'package:skyward/views/dashboard/widgets/current_outbound.dart';
import 'package:skyward/views/dashboard/widgets/profiles.dart';
import 'package:skyward/views/dashboard/widgets/proxy_groups.dart';
import 'package:skyward/views/page_large_title.dart';
import 'package:skyward/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class LiteDashboardView extends ConsumerWidget {
  const LiteDashboardView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final largeTitle =
        ViewScope.isMobileOf(context) && !context.isInCompactSheet;
    final scale = math
        .max(1.0, MediaQuery.textScalerOf(context).scale(1))
        .toDouble();
    final body = _LiteDashboardBody(
      scale: scale,
      top: largeTitle ? 0 : context.cardTopPadding,
    );
    return CommonScaffold(
      backgroundColor: DashboardColors.of(context).page,
      title: appLocalizations.proxies,
      largeTitle: largeTitle,
      body: largeTitle
          ? PageLargeTitle(
              title: appLocalizations.proxies,
              statusBarTop: MediaQuery.paddingOf(context).top,
              subtitle: const DashboardStatusLine(),
              body: body,
            )
          : body,
    );
  }
}

class _LiteDashboardBody extends StatelessWidget {
  const _LiteDashboardBody({required this.scale, required this.top});

  final double scale;
  final double top;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final side = dashboardMobileSideOf(constraints.maxWidth);
        final gap = 12 * scale;
        return DashboardDensityScope(
          density: DashboardDensity.mobile,
          scale: scale,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  side,
                  top,
                  side,
                  16 + context.bottomInset,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const CurrentOutboundCard(),
                    SizedBox(height: gap),
                    const ProxyGroupsSummaryCard(),
                    SizedBox(height: gap),
                    const ProfilesCard(),
                  ]),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
