// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notificationFeature)
const notificationFeatureProvider = NotificationFeatureProvider._();

final class NotificationFeatureProvider extends $FunctionalProvider<
    NotificationFeature,
    NotificationFeature,
    NotificationFeature> with $Provider<NotificationFeature> {
  const NotificationFeatureProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'notificationFeatureProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$notificationFeatureHash();

  @$internal
  @override
  $ProviderElement<NotificationFeature> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NotificationFeature create(Ref ref) {
    return notificationFeature(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationFeature value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationFeature>(value),
    );
  }
}

String _$notificationFeatureHash() =>
    r'd2be13f0da2b2b5d2692105f54706fdc0c199de3';
