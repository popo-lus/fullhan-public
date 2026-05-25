// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(koanCalendarService)
const koanCalendarServiceProvider = KoanCalendarServiceProvider._();

final class KoanCalendarServiceProvider extends $FunctionalProvider<
    KoanCalendarService,
    KoanCalendarService,
    KoanCalendarService> with $Provider<KoanCalendarService> {
  const KoanCalendarServiceProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'koanCalendarServiceProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$koanCalendarServiceHash();

  @$internal
  @override
  $ProviderElement<KoanCalendarService> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  KoanCalendarService create(Ref ref) {
    return koanCalendarService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KoanCalendarService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KoanCalendarService>(value),
    );
  }
}

String _$koanCalendarServiceHash() =>
    r'154957379c0a15ff3b536cafcb2dcac23661b355';
