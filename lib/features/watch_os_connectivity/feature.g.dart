// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(watchOsConnectivityFeature)
const watchOsConnectivityFeatureProvider =
    WatchOsConnectivityFeatureProvider._();

final class WatchOsConnectivityFeatureProvider extends $FunctionalProvider<
    WatchOsConnectivityFeature,
    WatchOsConnectivityFeature,
    WatchOsConnectivityFeature> with $Provider<WatchOsConnectivityFeature> {
  const WatchOsConnectivityFeatureProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'watchOsConnectivityFeatureProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$watchOsConnectivityFeatureHash();

  @$internal
  @override
  $ProviderElement<WatchOsConnectivityFeature> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WatchOsConnectivityFeature create(Ref ref) {
    return watchOsConnectivityFeature(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchOsConnectivityFeature value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchOsConnectivityFeature>(value),
    );
  }
}

String _$watchOsConnectivityFeatureHash() =>
    r'a12f3334c1ff52dc2c0c724ed8047ee48625a32c';
