// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_helper.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dioHelper)
const dioHelperProvider = DioHelperProvider._();

final class DioHelperProvider
    extends $FunctionalProvider<DioHelper, DioHelper, DioHelper>
    with $Provider<DioHelper> {
  const DioHelperProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'dioHelperProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$dioHelperHash();

  @$internal
  @override
  $ProviderElement<DioHelper> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DioHelper create(Ref ref) {
    return dioHelper(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DioHelper value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DioHelper>(value),
    );
  }
}

String _$dioHelperHash() => r'e7bbfa242b25a1b259488a0eafd5dab77d493bcf';
