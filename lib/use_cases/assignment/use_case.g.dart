// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'use_case.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(assignmentUseCase)
const assignmentUseCaseProvider = AssignmentUseCaseProvider._();

final class AssignmentUseCaseProvider extends $FunctionalProvider<
    AssignmentUseCase,
    AssignmentUseCase,
    AssignmentUseCase> with $Provider<AssignmentUseCase> {
  const AssignmentUseCaseProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'assignmentUseCaseProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$assignmentUseCaseHash();

  @$internal
  @override
  $ProviderElement<AssignmentUseCase> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AssignmentUseCase create(Ref ref) {
    return assignmentUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AssignmentUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AssignmentUseCase>(value),
    );
  }
}

String _$assignmentUseCaseHash() => r'0fac65db89ef0ab9556f13b822c87ecd58ea77d0';
