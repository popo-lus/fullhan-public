// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cleCalendarService)
const cleCalendarServiceProvider = CleCalendarServiceProvider._();

final class CleCalendarServiceProvider extends $FunctionalProvider<
    CleCalendarService,
    CleCalendarService,
    CleCalendarService> with $Provider<CleCalendarService> {
  const CleCalendarServiceProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'cleCalendarServiceProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$cleCalendarServiceHash();

  @$internal
  @override
  $ProviderElement<CleCalendarService> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CleCalendarService create(Ref ref) {
    return cleCalendarService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CleCalendarService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CleCalendarService>(value),
    );
  }
}

String _$cleCalendarServiceHash() =>
    r'1ea925eb23042cd68e06f2ada3cd509fe28d39e3';
