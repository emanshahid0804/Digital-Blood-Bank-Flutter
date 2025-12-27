// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'realtime_database_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RealtimeDatabaseController)
const realtimeDatabaseControllerProvider =
    RealtimeDatabaseControllerProvider._();

final class RealtimeDatabaseControllerProvider
    extends $AsyncNotifierProvider<RealtimeDatabaseController, void> {
  const RealtimeDatabaseControllerProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'realtimeDatabaseControllerProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$realtimeDatabaseControllerHash();

  @$internal
  @override
  RealtimeDatabaseController create() => RealtimeDatabaseController();
}

String _$realtimeDatabaseControllerHash() =>
    r'b2866c4cfdcebdde30e5ae1149fcf289302741e6';

abstract class _$RealtimeDatabaseController extends $AsyncNotifier<void> {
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
