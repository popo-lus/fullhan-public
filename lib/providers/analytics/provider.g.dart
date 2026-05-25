// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(firebaseAnalytics)
const firebaseAnalyticsProvider = FirebaseAnalyticsProvider._();

final class FirebaseAnalyticsProvider extends $FunctionalProvider<
    FirebaseAnalytics,
    FirebaseAnalytics,
    FirebaseAnalytics> with $Provider<FirebaseAnalytics> {
  const FirebaseAnalyticsProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'firebaseAnalyticsProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$firebaseAnalyticsHash();

  @$internal
  @override
  $ProviderElement<FirebaseAnalytics> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FirebaseAnalytics create(Ref ref) {
    return firebaseAnalytics(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseAnalytics value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseAnalytics>(value),
    );
  }
}

String _$firebaseAnalyticsHash() => r'56d00b6867092340320caab1234380c8d1c2583d';
