// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_route_guard.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authGuard)
const authGuardProvider = AuthGuardProvider._();

final class AuthGuardProvider
    extends $FunctionalProvider<AuthGuard, AuthGuard, AuthGuard>
    with $Provider<AuthGuard> {
  const AuthGuardProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'authGuardProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$authGuardHash();

  @$internal
  @override
  $ProviderElement<AuthGuard> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthGuard create(Ref ref) {
    return authGuard(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthGuard value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthGuard>(value),
    );
  }
}

String _$authGuardHash() => r'8524b0eb1412b2dd930b76ede7b2e8083f8a317a';
