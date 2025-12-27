// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(loadUserInformation)
const loadUserInformationProvider = LoadUserInformationFamily._();

final class LoadUserInformationProvider
    extends $FunctionalProvider<AsyncValue<AppUser>, AppUser, Stream<AppUser>>
    with $FutureModifier<AppUser>, $StreamProvider<AppUser> {
  const LoadUserInformationProvider._(
      {required LoadUserInformationFamily super.from,
      required String super.argument})
      : super(
          retry: null,
          name: r'loadUserInformationProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$loadUserInformationHash();

  @override
  String toString() {
    return r'loadUserInformationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<AppUser> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<AppUser> create(Ref ref) {
    final argument = this.argument as String;
    return loadUserInformation(
      ref,
      argument,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LoadUserInformationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$loadUserInformationHash() =>
    r'd3dc1ec65f5c23bd83a9f29d08a1752c3c8af2b9';

final class LoadUserInformationFamily extends $Family
    with $FunctionalFamilyOverride<Stream<AppUser>, String> {
  const LoadUserInformationFamily._()
      : super(
          retry: null,
          name: r'loadUserInformationProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  LoadUserInformationProvider call(
    String userId,
  ) =>
      LoadUserInformationProvider._(argument: userId, from: this);

  @override
  String toString() => r'loadUserInformationProvider';
}
