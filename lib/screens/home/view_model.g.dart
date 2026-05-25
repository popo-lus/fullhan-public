// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomePageVM)
const homePageVMProvider = HomePageVMProvider._();

final class HomePageVMProvider
    extends $AsyncNotifierProvider<HomePageVM, HomePageState> {
  const HomePageVMProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'homePageVMProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$homePageVMHash();

  @$internal
  @override
  HomePageVM create() => HomePageVM();
}

String _$homePageVMHash() => r'fecb1527c33fd9cece940f7c22024c22a55524e6';

abstract class _$HomePageVM extends $AsyncNotifier<HomePageState> {
  FutureOr<HomePageState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<HomePageState>, HomePageState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<HomePageState>, HomePageState>,
        AsyncValue<HomePageState>,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
