// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AssignmentPageVM)
const assignmentPageVMProvider = AssignmentPageVMFamily._();

final class AssignmentPageVMProvider
    extends $AsyncNotifierProvider<AssignmentPageVM, AssignmentPageState> {
  const AssignmentPageVMProvider._(
      {required AssignmentPageVMFamily super.from,
      required DateTime super.argument})
      : super(
          retry: null,
          name: r'assignmentPageVMProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$assignmentPageVMHash();

  @override
  String toString() {
    return r'assignmentPageVMProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AssignmentPageVM create() => AssignmentPageVM();

  @override
  bool operator ==(Object other) {
    return other is AssignmentPageVMProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$assignmentPageVMHash() => r'b2b1d343d83995eb139ad8150e6f24c7dc25ca88';

final class AssignmentPageVMFamily extends $Family
    with
        $ClassFamilyOverride<AssignmentPageVM, AsyncValue<AssignmentPageState>,
            AssignmentPageState, FutureOr<AssignmentPageState>, DateTime> {
  const AssignmentPageVMFamily._()
      : super(
          retry: null,
          name: r'assignmentPageVMProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  AssignmentPageVMProvider call(
    DateTime date,
  ) =>
      AssignmentPageVMProvider._(argument: date, from: this);

  @override
  String toString() => r'assignmentPageVMProvider';
}

abstract class _$AssignmentPageVM extends $AsyncNotifier<AssignmentPageState> {
  late final _$args = ref.$arg as DateTime;
  DateTime get date => _$args;

  FutureOr<AssignmentPageState> build(
    DateTime date,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(
      _$args,
    );
    final ref =
        this.ref as $Ref<AsyncValue<AssignmentPageState>, AssignmentPageState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<AssignmentPageState>, AssignmentPageState>,
        AsyncValue<AssignmentPageState>,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
