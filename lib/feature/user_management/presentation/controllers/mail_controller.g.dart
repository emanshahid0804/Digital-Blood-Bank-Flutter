// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MailController)
const mailControllerProvider = MailControllerProvider._();

final class MailControllerProvider
    extends $AsyncNotifierProvider<MailController, void> {
  const MailControllerProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'mailControllerProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$mailControllerHash();

  @$internal
  @override
  MailController create() => MailController();
}

String _$mailControllerHash() => r'b9fc9d7b9ecd0e944fc90a90ee7b0427cee5d14f';

abstract class _$MailController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<void>, void>,
        AsyncValue<void>,
        Object?,
        Object?>;
    element.handleValue(ref, null);
  }
}
