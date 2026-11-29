// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../core.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(coreHandler)
final coreHandlerProvider = CoreHandlerProvider._();

final class CoreHandlerProvider
    extends $FunctionalProvider<CoreController, CoreController, CoreController>
    with $Provider<CoreController> {
  CoreHandlerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'coreHandlerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$coreHandlerHash();

  @$internal
  @override
  $ProviderElement<CoreController> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CoreController create(Ref ref) {
    return coreHandler(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CoreController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CoreController>(value),
    );
  }
}

String _$coreHandlerHash() => r'b00cbd733d546e4edd1a0b9b98e9ace46da1eff2';

/// The config the Core is actually running with, after the subscription
/// script and patch merge. Unlike the raw profile file this carries the
/// script's `socks-port`/`redir-port`/`tproxy-port`/`port` values, so the port
/// settings page can show the ports that are really in effect.

@ProviderFor(runtimeConfig)
final runtimeConfigProvider = RuntimeConfigProvider._();

/// The config the Core is actually running with, after the subscription
/// script and patch merge. Unlike the raw profile file this carries the
/// script's `socks-port`/`redir-port`/`tproxy-port`/`port` values, so the port
/// settings page can show the ports that are really in effect.

final class RuntimeConfigProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, dynamic>>,
          Map<String, dynamic>,
          FutureOr<Map<String, dynamic>>
        >
    with
        $FutureModifier<Map<String, dynamic>>,
        $FutureProvider<Map<String, dynamic>> {
  /// The config the Core is actually running with, after the subscription
  /// script and patch merge. Unlike the raw profile file this carries the
  /// script's `socks-port`/`redir-port`/`tproxy-port`/`port` values, so the port
  /// settings page can show the ports that are really in effect.
  RuntimeConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'runtimeConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$runtimeConfigHash();

  @$internal
  @override
  $FutureProviderElement<Map<String, dynamic>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, dynamic>> create(Ref ref) {
    return runtimeConfig(ref);
  }
}

String _$runtimeConfigHash() => r'4c8a751ea7197fa59ad4b8ff823a38d066a69036';
