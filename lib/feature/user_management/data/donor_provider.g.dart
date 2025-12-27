// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Stream provider for fetching all donors from Firebase Realtime Database

@ProviderFor(donorStream)
const donorStreamProvider = DonorStreamProvider._();

/// Stream provider for fetching all donors from Firebase Realtime Database

final class DonorStreamProvider extends $FunctionalProvider<
        AsyncValue<List<AppUser>>, List<AppUser>, Stream<List<AppUser>>>
    with $FutureModifier<List<AppUser>>, $StreamProvider<List<AppUser>> {
  /// Stream provider for fetching all donors from Firebase Realtime Database
  const DonorStreamProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'donorStreamProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$donorStreamHash();

  @$internal
  @override
  $StreamProviderElement<List<AppUser>> $createElement(
          $ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<AppUser>> create(Ref ref) {
    return donorStream(ref);
  }
}

String _$donorStreamHash() => r'fab5c81b7088ff9dcecdb8f102e758f68942e30a';
