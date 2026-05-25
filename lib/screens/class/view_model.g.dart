// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ClassPageVM)
const classPageVMProvider = ClassPageVMFamily._();

final class ClassPageVMProvider
    extends $AsyncNotifierProvider<ClassPageVM, ClassPageState> {
  const ClassPageVMProvider._(
      {required ClassPageVMFamily super.from,
      required (
        DateTime,
        bool,
      )
          super.argument})
      : super(
          retry: null,
          name: r'classPageVMProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$classPageVMHash();

  @override
  String toString() {
    return r'classPageVMProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ClassPageVM create() => ClassPageVM();

  @override
  bool operator ==(Object other) {
    return other is ClassPageVMProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$classPageVMHash() => r'51177c26e7b4b82cc1b4ecf8919ab932d7ed7639';

final class ClassPageVMFamily extends $Family
    with
        $ClassFamilyOverride<
            ClassPageVM,
            AsyncValue<ClassPageState>,
            ClassPageState,
            FutureOr<ClassPageState>,
            (
              DateTime,
              bool,
            )> {
  const ClassPageVMFamily._()
      : super(
          retry: null,
          name: r'classPageVMProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  ClassPageVMProvider call(
    DateTime date,
    bool isWeekSelected,
  ) =>
      ClassPageVMProvider._(argument: (
        date,
        isWeekSelected,
      ), from: this);

  @override
  String toString() => r'classPageVMProvider';
}

abstract class _$ClassPageVM extends $AsyncNotifier<ClassPageState> {
  late final _$args = ref.$arg as (
    DateTime,
    bool,
  );
  DateTime get date => _$args.$1;
  bool get isWeekSelected => _$args.$2;

  FutureOr<ClassPageState> build(
    DateTime date,
    bool isWeekSelected,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(
      _$args.$1,
      _$args.$2,
    );
    final ref = this.ref as $Ref<AsyncValue<ClassPageState>, ClassPageState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<ClassPageState>, ClassPageState>,
        AsyncValue<ClassPageState>,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
