// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mail_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mailRepository)
const mailRepositoryProvider = MailRepositoryProvider._();

final class MailRepositoryProvider
    extends $FunctionalProvider<MailRepository, MailRepository, MailRepository>
    with $Provider<MailRepository> {
  const MailRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'mailRepositoryProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$mailRepositoryHash();

  @$internal
  @override
  $ProviderElement<MailRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MailRepository create(Ref ref) {
    return mailRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MailRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MailRepository>(value),
    );
  }
}

String _$mailRepositoryHash() => r'2fe53ef34aca51540625b53091b76d89b8d557c9';
