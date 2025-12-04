// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$avatarUrlsHash() => r'6206c2f82f24e325a13d096a96e58c3d898f5e8e';

/// See also [avatarUrls].
@ProviderFor(avatarUrls)
final avatarUrlsProvider = AutoDisposeFutureProvider<List<String>>.internal(
  avatarUrls,
  name: r'avatarUrlsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$avatarUrlsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AvatarUrlsRef = AutoDisposeFutureProviderRef<List<String>>;
String _$avatarControllerHash() => r'd453caa2fbbe20295b923a99aeb0cb9f2656dce8';

/// See also [AvatarController].
@ProviderFor(AvatarController)
final avatarControllerProvider =
    AsyncNotifierProvider<AvatarController, String?>.internal(
  AvatarController.new,
  name: r'avatarControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$avatarControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AvatarController = AsyncNotifier<String?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
