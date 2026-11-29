import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skyward/common/common.dart';
import 'package:skyward/enum/enum.dart';
import 'package:skyward/lite/lite_style.dart';
import 'package:skyward/manager/core_manager.dart';
import 'package:skyward/models/models.dart';
import 'package:skyward/providers/app.dart';
import 'package:skyward/state.dart';

class LiteLogsView extends ConsumerStatefulWidget {
  const LiteLogsView({super.key, this.listenToCore = true});

  /// Allows screenshot tests to render the real page without attaching to a
  /// running native core. Production routes keep the default live stream.
  final bool listenToCore;

  @override
  ConsumerState<LiteLogsView> createState() => _LiteLogsViewState();
}

class _LiteLogsViewState extends ConsumerState<LiteLogsView> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();
  List<Log> _logs = const [];
  LogLevel? _level;
  bool _autoFollow = true;

  @override
  void initState() {
    super.initState();
    if (widget.listenToCore) syncCoreLogStream(ref);
    _logs = ref.read(logsProvider).list;
    ref.listenManual(logsProvider.select((state) => state.revision), (_, _) {
      if (!mounted) return;
      setState(() => _logs = ref.read(logsProvider).list);
      _scrollToEnd();
    });
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    if (mounted) setState(() {});
  }

  void _scrollToEnd() {
    if (!_autoFollow) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients || !_autoFollow) return;
      _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
    });
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    _scrollController.dispose();
    super.dispose();
  }

  List<Log> get _visibleLogs {
    final query = _searchController.text.trim().toLowerCase();
    return _logs.where((log) {
      if (_level != null && log.logLevel != _level) return false;
      if (query.isEmpty) return true;
      return log.payload.toLowerCase().contains(query) ||
          log.logLevel.name.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> _export() async {
    final l = context.appLocalizations;
    final result = await globalState.safeRun<bool>(
      () => ref.read(logsProvider.notifier).exportLogs(),
      title: l.exportLogs,
    );
    if (result != true || !mounted) return;
    unawaited(
      dialogs.showAlert(
        title: l.tip,
        message: TextSpan(text: l.exportSuccess),
      ),
    );
  }

  Color _levelColor(LitePalette palette, LogLevel level) => switch (level) {
    LogLevel.error => const Color(0xFFDC3E45),
    LogLevel.warning => palette.warning,
    LogLevel.info => palette.accent,
    LogLevel.debug || LogLevel.silent => palette.muted,
  };

  Widget _logCard(BuildContext context, Log log) {
    final palette = LitePalette.of(context);
    final payload = LogPayload.parse(log.payload);
    final route = payload.route;
    final color = _levelColor(palette, log.logLevel);
    final message = route?.destination ?? payload.message;
    return LitePanel(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      radius: 19,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  log.dateTime,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: palette.muted,
                    fontSize: 10,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(.13),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  log.logLevel.name.toUpperCase(),
                  style: TextStyle(
                    color: color,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: .5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SelectableText(
            message.isEmpty ? log.payload : message,
            style: TextStyle(
              color: palette.text,
              fontSize: 13,
              height: 1.35,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (route != null && route.error.isNotEmpty) ...[
            const SizedBox(height: 5),
            SelectableText(
              route.error,
              style: TextStyle(
                color: const Color(0xFFDC3E45).withOpacity(.9),
                fontSize: 11,
              ),
            ),
          ],
          if (payload.tag.isNotEmpty || route != null) ...[
            const SizedBox(height: 6),
            Text(
              [
                payload.tag,
                if (route case final route?) ...[
                  route.source,
                  route.sourceDetail,
                  if (route.proxy.isNotEmpty) route.proxy,
                ],
              ].where((value) => value.isNotEmpty).join(' · '),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: palette.muted, fontSize: 10),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = LitePalette.of(context);
    final l = context.appLocalizations;
    final logs = _visibleLogs;
    return LiteSubpageScaffold(
      title: liteCopy(context, 'Connection logs', '连接日志'),
      subtitle: liteCopy(
        context,
        'Search, filter and export core output.',
        '搜索、筛选并导出核心日志。',
      ),
      icon: Icons.article_outlined,
      trailing: IconButton(
        tooltip: l.exportLogs,
        onPressed: _export,
        color: palette.accentInk,
        icon: const Icon(Icons.ios_share_rounded),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 11),
            child: LitePanel(
              padding: const EdgeInsets.fromLTRB(14, 5, 8, 5),
              radius: 20,
              child: Row(
                children: [
                  Icon(Icons.search_rounded, color: palette.muted, size: 21),
                  const SizedBox(width: 9),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      style: TextStyle(color: palette.text, fontSize: 13),
                      decoration: InputDecoration(
                        hintText: liteCopy(context, 'Search logs', '搜索日志'),
                        hintStyle: TextStyle(color: palette.muted),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: _autoFollow
                        ? liteCopy(context, 'Pause follow', '暂停跟随')
                        : liteCopy(context, 'Follow latest', '跟随最新'),
                    onPressed: () {
                      setState(() => _autoFollow = !_autoFollow);
                      if (_autoFollow) _scrollToEnd();
                    },
                    icon: Icon(
                      _autoFollow
                          ? Icons.vertical_align_bottom_rounded
                          : Icons.pause_rounded,
                      color: _autoFollow ? palette.accent : palette.muted,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 38,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              children: [
                _levelChip(context, null, liteCopy(context, 'All', '全部')),
                for (final level in LogLevel.values.where(
                  (value) => value != LogLevel.silent,
                ))
                  _levelChip(context, level, level.name),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: logs.isEmpty
                ? _emptyState(context, palette)
                : NotificationListener<UserScrollNotification>(
                    onNotification: (notification) {
                      if (notification.direction != ScrollDirection.idle &&
                          notification.direction == ScrollDirection.reverse &&
                          _autoFollow) {
                        setState(() => _autoFollow = false);
                      }
                      return false;
                    },
                    child: ListView.separated(
                      controller: _scrollController,
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                      itemCount: logs.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 9),
                      itemBuilder: (context, index) =>
                          _logCard(context, logs[index]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _levelChip(BuildContext context, LogLevel? level, String label) {
    final palette = LitePalette.of(context);
    final selected = _level == level;
    return Padding(
      padding: const EdgeInsets.only(right: 7),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        onSelected: (_) => setState(() => _level = level),
        backgroundColor: palette.surface.withOpacity(.58),
        selectedColor: palette.accentSoft,
        labelStyle: TextStyle(
          color: selected ? palette.accentInk : palette.muted,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
        side: BorderSide(color: palette.border.withOpacity(.58)),
        visualDensity: VisualDensity.compact,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }

  Widget _emptyState(BuildContext context, LitePalette palette) {
    final query = _searchController.text.trim();
    final isFiltered = query.isNotEmpty || _level != null;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: palette.surface.withOpacity(.66),
                shape: BoxShape.circle,
                border: Border.all(color: palette.border.withOpacity(.55)),
              ),
              child: Icon(
                isFiltered ? Icons.search_off_rounded : Icons.article_outlined,
                color: palette.accent,
                size: 29,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              isFiltered
                  ? liteCopy(context, 'No matching logs', '没有匹配的日志')
                  : liteCopy(context, 'Waiting for core logs', '等待核心日志'),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: palette.text,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              isFiltered
                  ? liteCopy(
                      context,
                      'Try another query or level.',
                      '试试其他关键词或级别。',
                    )
                  : liteCopy(
                      context,
                      'Logs appear here while the proxy core is running.',
                      '代理核心运行时，日志会显示在这里。',
                    ),
              textAlign: TextAlign.center,
              style: TextStyle(color: palette.muted, fontSize: 12, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
