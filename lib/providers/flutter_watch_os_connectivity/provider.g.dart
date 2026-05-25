// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(flutterWatchOsConnectivity)
const flutterWatchOsConnectivityProvider =
    FlutterWatchOsConnectivityProvider._();

final class FlutterWatchOsConnectivityProvider extends $FunctionalProvider<
    FlutterWatchOsConnectivity,
    FlutterWatchOsConnectivity,
    FlutterWatchOsConnectivity> with $Provider<FlutterWatchOsConnectivity> {
  const FlutterWatchOsConnectivityProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'flutterWatchOsConnectivityProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$flutterWatchOsConnectivityHash();

  @$internal
  @override
  $ProviderElement<FlutterWatchOsConnectivity> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FlutterWatchOsConnectivity create(Ref ref) {
    return flutterWatchOsConnectivity(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterWatchOsConnectivity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterWatchOsConnectivity>(value),
    );
  }
}

String _$flutterWatchOsConnectivityHash() =>
    r'1793e1dc84d01976a44534f03573cd18fe46dab5';
