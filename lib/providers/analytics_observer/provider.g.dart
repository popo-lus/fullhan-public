// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(firebaseAnalyticsObserver)
const firebaseAnalyticsObserverProvider = FirebaseAnalyticsObserverProvider._();

final class FirebaseAnalyticsObserverProvider extends $FunctionalProvider<
    FirebaseAnalyticsObserver,
    FirebaseAnalyticsObserver,
    FirebaseAnalyticsObserver> with $Provider<FirebaseAnalyticsObserver> {
  const FirebaseAnalyticsObserverProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'firebaseAnalyticsObserverProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$firebaseAnalyticsObserverHash();

  @$internal
  @override
  $ProviderElement<FirebaseAnalyticsObserver> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FirebaseAnalyticsObserver create(Ref ref) {
    return firebaseAnalyticsObserver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseAnalyticsObserver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseAnalyticsObserver>(value),
    );
  }
}

String _$firebaseAnalyticsObserverHash() =>
    r'fb5ccc4c1ec962d4fbafa5f437d52f86e2b488ab';
