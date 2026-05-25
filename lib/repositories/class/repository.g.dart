// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(classRepository)
const classRepositoryProvider = ClassRepositoryProvider._();

final class ClassRepositoryProvider extends $FunctionalProvider<ClassRepository,
    ClassRepository, ClassRepository> with $Provider<ClassRepository> {
  const ClassRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'classRepositoryProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$classRepositoryHash();

  @$internal
  @override
  $ProviderElement<ClassRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ClassRepository create(Ref ref) {
    return classRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClassRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClassRepository>(value),
    );
  }
}

String _$classRepositoryHash() => r'ed96ab8947bc09c34723a095c60b752000b8801b';

@ProviderFor(ClassesRepoCache)
const classesRepoCacheProvider = ClassesRepoCacheProvider._();

final class ClassesRepoCacheProvider
    extends $NotifierProvider<ClassesRepoCache, Result<Classes>> {
  const ClassesRepoCacheProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'classesRepoCacheProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$classesRepoCacheHash();

  @$internal
  @override
  ClassesRepoCache create() => ClassesRepoCache();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Result<Classes> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Result<Classes>>(value),
    );
  }
}

String _$classesRepoCacheHash() => r'57fce34d0c134bcee01b1442fa90f7e8cd81733d';

abstract class _$ClassesRepoCache extends $Notifier<Result<Classes>> {
  Result<Classes> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Result<Classes>, Result<Classes>>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<Result<Classes>, Result<Classes>>,
        Result<Classes>,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
