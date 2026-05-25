// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(watchOsConnectivityService)
const watchOsConnectivityServiceProvider =
    WatchOsConnectivityServiceProvider._();

final class WatchOsConnectivityServiceProvider extends $FunctionalProvider<
    WatchOsConnectivityService,
    WatchOsConnectivityService,
    WatchOsConnectivityService> with $Provider<WatchOsConnectivityService> {
  const WatchOsConnectivityServiceProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'watchOsConnectivityServiceProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$watchOsConnectivityServiceHash();

  @$internal
  @override
  $ProviderElement<WatchOsConnectivityService> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WatchOsConnectivityService create(Ref ref) {
    return watchOsConnectivityService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchOsConnectivityService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchOsConnectivityService>(value),
    );
  }
}

String _$watchOsConnectivityServiceHash() =>
    r'0bf62b4b9e2dd1cef251a97e07dd9fb0690048ab';
