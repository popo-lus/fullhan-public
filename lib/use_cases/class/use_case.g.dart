// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'use_case.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(classUseCase)
const classUseCaseProvider = ClassUseCaseProvider._();

final class ClassUseCaseProvider
    extends $FunctionalProvider<ClassUseCase, ClassUseCase, ClassUseCase>
    with $Provider<ClassUseCase> {
  const ClassUseCaseProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'classUseCaseProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$classUseCaseHash();

  @$internal
  @override
  $ProviderElement<ClassUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ClassUseCase create(Ref ref) {
    return classUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClassUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClassUseCase>(value),
    );
  }
}

String _$classUseCaseHash() => r'1980349c7743c93ebf44de3161bcee96d948fa22';
