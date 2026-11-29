import 'package:skyward/core/controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/core.g.dart';

@Riverpod(keepAlive: true)
CoreController coreHandler(Ref ref) => coreController;

/// The config the Core is actually running with, after the subscription
/// script and patch merge. Unlike the raw profile file this carries the
/// script's `socks-port`/`redir-port`/`tproxy-port`/`port` values, so the port
/// settings page can show the ports that are really in effect.
@Riverpod(keepAlive: true)
Future<Map<String, dynamic>> runtimeConfig(Ref ref) async {
  return ref.read(coreHandlerProvider).getRuntimeConfig();
}
