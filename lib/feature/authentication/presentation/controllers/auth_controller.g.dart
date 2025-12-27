// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AuthController)
const authControllerProvider = AuthControllerProvider._();

final class AuthControllerProvider
    extends $NotifierProvider<AuthController, AsyncValue<AppUser?>> {
  const AuthControllerProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'authControllerProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$authControllerHash();

  @$internal
  @override
  AuthController create() => AuthController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<AppUser?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<AppUser?>>(value),
    );
  }
}

String _$authControllerHash() => r'd6a0fa6a0e98669ed89389ad2ed0fc0828c3f28f';

abstract class _$AuthController extends $Notifier<AsyncValue<AppUser?>> {
  AsyncValue<AppUser?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<AppUser?>, AsyncValue<AppUser?>>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<AppUser?>, AsyncValue<AppUser?>>,
        AsyncValue<AppUser?>,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
