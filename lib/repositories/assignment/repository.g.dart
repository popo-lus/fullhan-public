// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(assignmentRepository)
const assignmentRepositoryProvider = AssignmentRepositoryProvider._();

final class AssignmentRepositoryProvider extends $FunctionalProvider<
    AssignmentRepository,
    AssignmentRepository,
    AssignmentRepository> with $Provider<AssignmentRepository> {
  const AssignmentRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'assignmentRepositoryProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$assignmentRepositoryHash();

  @$internal
  @override
  $ProviderElement<AssignmentRepository> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AssignmentRepository create(Ref ref) {
    return assignmentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AssignmentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AssignmentRepository>(value),
    );
  }
}

String _$assignmentRepositoryHash() =>
    r'b9c65f4fe74e3a0fcb6f138712c3c73bb580d8fd';

@ProviderFor(AssignmentRepoCache)
const assignmentRepoCacheProvider = AssignmentRepoCacheProvider._();

final class AssignmentRepoCacheProvider
    extends $NotifierProvider<AssignmentRepoCache, Result<Assignments>> {
  const AssignmentRepoCacheProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'assignmentRepoCacheProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$assignmentRepoCacheHash();

  @$internal
  @override
  AssignmentRepoCache create() => AssignmentRepoCache();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Result<Assignments> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Result<Assignments>>(value),
    );
  }
}

String _$assignmentRepoCacheHash() =>
    r'8e4b122aeff2b03d29e5601a0d781c9a30c11e6a';

abstract class _$AssignmentRepoCache extends $Notifier<Result<Assignments>> {
  Result<Assignments> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Result<Assignments>, Result<Assignments>>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<Result<Assignments>, Result<Assignments>>,
        Result<Assignments>,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
