// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SettingsPageVM)
const settingsPageVMProvider = SettingsPageVMProvider._();

final class SettingsPageVMProvider
    extends $NotifierProvider<SettingsPageVM, SettingsPageState> {
  const SettingsPageVMProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'settingsPageVMProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$settingsPageVMHash();

  @$internal
  @override
  SettingsPageVM create() => SettingsPageVM();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettingsPageState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettingsPageState>(value),
    );
  }
}

String _$settingsPageVMHash() => r'b66464d0f47b4a081d7c2dc025cd58d5f383a4fe';

abstract class _$SettingsPageVM extends $Notifier<SettingsPageState> {
  SettingsPageState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<SettingsPageState, SettingsPageState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<SettingsPageState, SettingsPageState>,
        SettingsPageState,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
