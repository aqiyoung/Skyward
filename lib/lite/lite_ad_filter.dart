import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skyward/database/database.dart';
import 'package:skyward/features/ad_block/ad_block.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/providers/providers.dart';

class LiteAdFilteringView extends ConsumerStatefulWidget {
  const LiteAdFilteringView({super.key});

  @override
  ConsumerState<LiteAdFilteringView> createState() =>
      _LiteAdFilteringViewState();
}

class _LiteAdFilteringViewState extends ConsumerState<LiteAdFilteringView> {
  Timer? _refreshTimer;
  int? _blockedCount;
  bool _countError = false;
  bool _refreshing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_refreshBlockedCount());
      _refreshTimer = Timer.periodic(
        ref.read(trafficSampleIntervalProvider),
        (_) => unawaited(_refreshBlockedCount()),
      );
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _refreshBlockedCount() async {
    if (_refreshing) return;
    _refreshing = true;
    try {
      final now = DateTime.now();
      final retention = ref.read(trafficHistoryRetentionProvider);
      final count = await database.trafficRecordsDao.countByRulePayloads(
        adBlockRulePayloads,
        now.subtract(retention),
        now,
      );
      if (mounted && (_blockedCount != count || _countError)) {
        setState(() {
          _blockedCount = count;
          _countError = false;
        });
      }
    } catch (_) {
      if (mounted && !_countError) setState(() => _countError = true);
    } finally {
      _refreshing = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final enabled = ref.watch(
      appSettingProvider.select((state) => state.adBlock),
    );
    ref.watch(trafficSamplerProvider);

    return LiteSubpageScaffold(
      title: liteCopy(context, 'Ad filtering', '广告过滤'),
      subtitle: liteCopy(
        context,
        'Optional DNS filtering and recent activity',
        '可选 DNS 过滤与近期拦截记录',
      ),
      icon: Icons.shield_outlined,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 24),
        children: [
          LitePanel(
            padding: const EdgeInsets.fromLTRB(17, 16, 13, 15),
            radius: 22,
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.shield_outlined, color: palette.text, size: 24),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            liteCopy(
                              context,
                              'Ad and tracker filtering',
                              '广告与跟踪器过滤',
                            ),
                            style: TextStyle(
                              color: palette.text,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            liteCopy(
                              context,
                              'Block requests to built-in ad and tracker domains.',
                              '拦截内置广告与跟踪器域名请求。',
                            ),
                            style: TextStyle(
                              color: palette.muted,
                              fontSize: 11,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Switch.adaptive(
                      value: enabled,
                      activeColor: palette.accent,
                      onChanged: (value) {
                        ref
                            .read(appSettingProvider.notifier)
                            .update((state) => state.copyWith(adBlock: value));
                        unawaited(
                          ref
                              .read(setupActionProvider.notifier)
                              .applyProfile(force: true),
                        );
                      },
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Divider(height: 1, color: palette.border),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            liteCopy(
                              context,
                              'Blocked connections',
                              '已拦截连接',
                            ),
                            style: TextStyle(
                              color: palette.text,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            liteCopy(
                              context,
                              'Recorded locally · last 90 days',
                              '本机记录 · 最近 90 天',
                            ),
                            style: TextStyle(color: palette.muted, fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      _countError ? '—' : (_blockedCount?.toString() ?? '…'),
                      style: TextStyle(
                        color: palette.accent,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              liteCopy(
                context,
                'The count includes matching connections captured in local history while the proxy is running. Very short-lived requests may not be recorded.',
                '数量按代理运行时写入本机历史的匹配连接统计；持续时间很短的请求可能不会被记录。',
              ),
              style: TextStyle(color: palette.muted, fontSize: 11, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
