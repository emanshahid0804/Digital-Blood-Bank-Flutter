// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'realtime_database_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ===================== RIVERPOD PROVIDERS =====================

@ProviderFor(realtimeDatabaseRepository)
const realtimeDatabaseRepositoryProvider =
    RealtimeDatabaseRepositoryProvider._();

/// ===================== RIVERPOD PROVIDERS =====================

final class RealtimeDatabaseRepositoryProvider extends $FunctionalProvider<
    RealtimeDatabaseRepository,
    RealtimeDatabaseRepository,
    RealtimeDatabaseRepository> with $Provider<RealtimeDatabaseRepository> {
  /// ===================== RIVERPOD PROVIDERS =====================
  const RealtimeDatabaseRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'realtimeDatabaseRepositoryProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$realtimeDatabaseRepositoryHash();

  @$internal
  @override
  $ProviderElement<RealtimeDatabaseRepository> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RealtimeDatabaseRepository create(Ref ref) {
    return realtimeDatabaseRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RealtimeDatabaseRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RealtimeDatabaseRepository>(value),
    );
  }
}

String _$realtimeDatabaseRepositoryHash() =>
    r'6b2f7a1efa21288452cdf7dd84bd5fb0563f4555';

@ProviderFor(loadDonors)
const loadDonorsProvider = LoadDonorsProvider._();

final class LoadDonorsProvider extends $FunctionalProvider<
        AsyncValue<List<AppUser>>, List<AppUser>, Stream<List<AppUser>>>
    with $FutureModifier<List<AppUser>>, $StreamProvider<List<AppUser>> {
  const LoadDonorsProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'loadDonorsProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$loadDonorsHash();

  @$internal
  @override
  $StreamProviderElement<List<AppUser>> $createElement(
          $ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<AppUser>> create(Ref ref) {
    return loadDonors(ref);
  }
}

String _$loadDonorsHash() => r'ab052c1a8a10c222c053bd7acb7962b4baaa0bf3';

@ProviderFor(loadSpecificBloodGroupDonors)
const loadSpecificBloodGroupDonorsProvider =
    LoadSpecificBloodGroupDonorsFamily._();

final class LoadSpecificBloodGroupDonorsProvider extends $FunctionalProvider<
        AsyncValue<List<AppUser>>, List<AppUser>, Stream<List<AppUser>>>
    with $FutureModifier<List<AppUser>>, $StreamProvider<List<AppUser>> {
  const LoadSpecificBloodGroupDonorsProvider._(
      {required LoadSpecificBloodGroupDonorsFamily super.from,
      required String super.argument})
      : super(
          retry: null,
          name: r'loadSpecificBloodGroupDonorsProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$loadSpecificBloodGroupDonorsHash();

  @override
  String toString() {
    return r'loadSpecificBloodGroupDonorsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<AppUser>> $createElement(
          $ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<AppUser>> create(Ref ref) {
    final argument = this.argument as String;
    return loadSpecificBloodGroupDonors(
      ref,
      argument,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LoadSpecificBloodGroupDonorsProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$loadSpecificBloodGroupDonorsHash() =>
    r'94e9c2020670ba0abb6b709e30665304325ccd08';

final class LoadSpecificBloodGroupDonorsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<AppUser>>, String> {
  const LoadSpecificBloodGroupDonorsFamily._()
      : super(
          retry: null,
          name: r'loadSpecificBloodGroupDonorsProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  LoadSpecificBloodGroupDonorsProvider call(
    String bloodGroup,
  ) =>
      LoadSpecificBloodGroupDonorsProvider._(argument: bloodGroup, from: this);

  @override
  String toString() => r'loadSpecificBloodGroupDonorsProvider';
}

@ProviderFor(loadNotifications)
const loadNotificationsProvider = LoadNotificationsFamily._();

final class LoadNotificationsProvider extends $FunctionalProvider<
        AsyncValue<List<AppNotification>>,
        List<AppNotification>,
        Stream<List<AppNotification>>>
    with
        $FutureModifier<List<AppNotification>>,
        $StreamProvider<List<AppNotification>> {
  const LoadNotificationsProvider._(
      {required LoadNotificationsFamily super.from,
      required String super.argument})
      : super(
          retry: null,
          name: r'loadNotificationsProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$loadNotificationsHash();

  @override
  String toString() {
    return r'loadNotificationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<AppNotification>> $createElement(
          $ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<AppNotification>> create(Ref ref) {
    final argument = this.argument as String;
    return loadNotifications(
      ref,
      argument,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LoadNotificationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$loadNotificationsHash() => r'ff67bb59195dcb1024ec4887ba9e99a8fe2ce5c7';

final class LoadNotificationsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<AppNotification>>, String> {
  const LoadNotificationsFamily._()
      : super(
          retry: null,
          name: r'loadNotificationsProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  LoadNotificationsProvider call(
    String userId,
  ) =>
      LoadNotificationsProvider._(argument: userId, from: this);

  @override
  String toString() => r'loadNotificationsProvider';
}

@ProviderFor(loadEmailedUserIds)
const loadEmailedUserIdsProvider = LoadEmailedUserIdsFamily._();

final class LoadEmailedUserIdsProvider extends $FunctionalProvider<
        AsyncValue<List<String>>, List<String>, Stream<List<String>>>
    with $FutureModifier<List<String>>, $StreamProvider<List<String>> {
  const LoadEmailedUserIdsProvider._(
      {required LoadEmailedUserIdsFamily super.from,
      required String super.argument})
      : super(
          retry: null,
          name: r'loadEmailedUserIdsProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$loadEmailedUserIdsHash();

  @override
  String toString() {
    return r'loadEmailedUserIdsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<String>> $createElement(
          $ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<String>> create(Ref ref) {
    final argument = this.argument as String;
    return loadEmailedUserIds(
      ref,
      argument,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LoadEmailedUserIdsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$loadEmailedUserIdsHash() =>
    r'68a878da9a3ca3f93b8c56d07fa04ae60d8a4ebf';

final class LoadEmailedUserIdsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<String>>, String> {
  const LoadEmailedUserIdsFamily._()
      : super(
          retry: null,
          name: r'loadEmailedUserIdsProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  LoadEmailedUserIdsProvider call(
    String userId,
  ) =>
      LoadEmailedUserIdsProvider._(argument: userId, from: this);

  @override
  String toString() => r'loadEmailedUserIdsProvider';
}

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
    r'9db5c5f39cb46ad42ca416ba85237d8685893488';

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
