// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manga_details_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mangaDetailsHash() => r'8397bb06931789776e5086c882d69d61af1f8d9c';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [mangaDetails].
@ProviderFor(mangaDetails)
const mangaDetailsProvider = MangaDetailsFamily();

/// See also [mangaDetails].
class MangaDetailsFamily extends Family<AsyncValue<Manga>> {
  /// See also [mangaDetails].
  const MangaDetailsFamily();

  /// See also [mangaDetails].
  MangaDetailsProvider call(
    int id,
  ) {
    return MangaDetailsProvider(
      id,
    );
  }

  @override
  MangaDetailsProvider getProviderOverride(
    covariant MangaDetailsProvider provider,
  ) {
    return call(
      provider.id,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'mangaDetailsProvider';
}

/// See also [mangaDetails].
class MangaDetailsProvider extends AutoDisposeFutureProvider<Manga> {
  /// See also [mangaDetails].
  MangaDetailsProvider(
    int id,
  ) : this._internal(
          (ref) => mangaDetails(
            ref as MangaDetailsRef,
            id,
          ),
          from: mangaDetailsProvider,
          name: r'mangaDetailsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$mangaDetailsHash,
          dependencies: MangaDetailsFamily._dependencies,
          allTransitiveDependencies:
              MangaDetailsFamily._allTransitiveDependencies,
          id: id,
        );

  MangaDetailsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  Override overrideWith(
    FutureOr<Manga> Function(MangaDetailsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MangaDetailsProvider._internal(
        (ref) => create(ref as MangaDetailsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Manga> createElement() {
    return _MangaDetailsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MangaDetailsProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MangaDetailsRef on AutoDisposeFutureProviderRef<Manga> {
  /// The parameter `id` of this provider.
  int get id;
}

class _MangaDetailsProviderElement
    extends AutoDisposeFutureProviderElement<Manga> with MangaDetailsRef {
  _MangaDetailsProviderElement(super.provider);

  @override
  int get id => (origin as MangaDetailsProvider).id;
}

String _$mangaChaptersHash() => r'b55e9afff34c984691538eb93e880277d5cd696d';

/// See also [mangaChapters].
@ProviderFor(mangaChapters)
const mangaChaptersProvider = MangaChaptersFamily();

/// See also [mangaChapters].
class MangaChaptersFamily extends Family<AsyncValue<List<Chapter>>> {
  /// See also [mangaChapters].
  const MangaChaptersFamily();

  /// See also [mangaChapters].
  MangaChaptersProvider call(
    int mangaId,
  ) {
    return MangaChaptersProvider(
      mangaId,
    );
  }

  @override
  MangaChaptersProvider getProviderOverride(
    covariant MangaChaptersProvider provider,
  ) {
    return call(
      provider.mangaId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'mangaChaptersProvider';
}

/// See also [mangaChapters].
class MangaChaptersProvider extends AutoDisposeFutureProvider<List<Chapter>> {
  /// See also [mangaChapters].
  MangaChaptersProvider(
    int mangaId,
  ) : this._internal(
          (ref) => mangaChapters(
            ref as MangaChaptersRef,
            mangaId,
          ),
          from: mangaChaptersProvider,
          name: r'mangaChaptersProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$mangaChaptersHash,
          dependencies: MangaChaptersFamily._dependencies,
          allTransitiveDependencies:
              MangaChaptersFamily._allTransitiveDependencies,
          mangaId: mangaId,
        );

  MangaChaptersProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.mangaId,
  }) : super.internal();

  final int mangaId;

  @override
  Override overrideWith(
    FutureOr<List<Chapter>> Function(MangaChaptersRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MangaChaptersProvider._internal(
        (ref) => create(ref as MangaChaptersRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        mangaId: mangaId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Chapter>> createElement() {
    return _MangaChaptersProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MangaChaptersProvider && other.mangaId == mangaId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, mangaId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MangaChaptersRef on AutoDisposeFutureProviderRef<List<Chapter>> {
  /// The parameter `mangaId` of this provider.
  int get mangaId;
}

class _MangaChaptersProviderElement
    extends AutoDisposeFutureProviderElement<List<Chapter>>
    with MangaChaptersRef {
  _MangaChaptersProviderElement(super.provider);

  @override
  int get mangaId => (origin as MangaChaptersProvider).mangaId;
}

String _$relatedMangaHash() => r'78f6983c7362525c95ea2a72b41ff12e9b97c18a';

/// See also [relatedManga].
@ProviderFor(relatedManga)
const relatedMangaProvider = RelatedMangaFamily();

/// See also [relatedManga].
class RelatedMangaFamily extends Family<AsyncValue<List<Manga>>> {
  /// See also [relatedManga].
  const RelatedMangaFamily();

  /// See also [relatedManga].
  RelatedMangaProvider call(
    int id,
  ) {
    return RelatedMangaProvider(
      id,
    );
  }

  @override
  RelatedMangaProvider getProviderOverride(
    covariant RelatedMangaProvider provider,
  ) {
    return call(
      provider.id,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'relatedMangaProvider';
}

/// See also [relatedManga].
class RelatedMangaProvider extends AutoDisposeFutureProvider<List<Manga>> {
  /// See also [relatedManga].
  RelatedMangaProvider(
    int id,
  ) : this._internal(
          (ref) => relatedManga(
            ref as RelatedMangaRef,
            id,
          ),
          from: relatedMangaProvider,
          name: r'relatedMangaProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$relatedMangaHash,
          dependencies: RelatedMangaFamily._dependencies,
          allTransitiveDependencies:
              RelatedMangaFamily._allTransitiveDependencies,
          id: id,
        );

  RelatedMangaProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  Override overrideWith(
    FutureOr<List<Manga>> Function(RelatedMangaRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RelatedMangaProvider._internal(
        (ref) => create(ref as RelatedMangaRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Manga>> createElement() {
    return _RelatedMangaProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RelatedMangaProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin RelatedMangaRef on AutoDisposeFutureProviderRef<List<Manga>> {
  /// The parameter `id` of this provider.
  int get id;
}

class _RelatedMangaProviderElement
    extends AutoDisposeFutureProviderElement<List<Manga>> with RelatedMangaRef {
  _RelatedMangaProviderElement(super.provider);

  @override
  int get id => (origin as RelatedMangaProvider).id;
}

String _$favoriteStatusHash() => r'b73426991fbbd3da65470ddfbcb00c7ad7c1a5d2';

abstract class _$FavoriteStatus
    extends BuildlessAutoDisposeAsyncNotifier<bool> {
  late final int mangaId;

  FutureOr<bool> build(
    int mangaId,
  );
}

/// See also [FavoriteStatus].
@ProviderFor(FavoriteStatus)
const favoriteStatusProvider = FavoriteStatusFamily();

/// See also [FavoriteStatus].
class FavoriteStatusFamily extends Family<AsyncValue<bool>> {
  /// See also [FavoriteStatus].
  const FavoriteStatusFamily();

  /// See also [FavoriteStatus].
  FavoriteStatusProvider call(
    int mangaId,
  ) {
    return FavoriteStatusProvider(
      mangaId,
    );
  }

  @override
  FavoriteStatusProvider getProviderOverride(
    covariant FavoriteStatusProvider provider,
  ) {
    return call(
      provider.mangaId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'favoriteStatusProvider';
}

/// See also [FavoriteStatus].
class FavoriteStatusProvider
    extends AutoDisposeAsyncNotifierProviderImpl<FavoriteStatus, bool> {
  /// See also [FavoriteStatus].
  FavoriteStatusProvider(
    int mangaId,
  ) : this._internal(
          () => FavoriteStatus()..mangaId = mangaId,
          from: favoriteStatusProvider,
          name: r'favoriteStatusProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$favoriteStatusHash,
          dependencies: FavoriteStatusFamily._dependencies,
          allTransitiveDependencies:
              FavoriteStatusFamily._allTransitiveDependencies,
          mangaId: mangaId,
        );

  FavoriteStatusProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.mangaId,
  }) : super.internal();

  final int mangaId;

  @override
  FutureOr<bool> runNotifierBuild(
    covariant FavoriteStatus notifier,
  ) {
    return notifier.build(
      mangaId,
    );
  }

  @override
  Override overrideWith(FavoriteStatus Function() create) {
    return ProviderOverride(
      origin: this,
      override: FavoriteStatusProvider._internal(
        () => create()..mangaId = mangaId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        mangaId: mangaId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<FavoriteStatus, bool>
      createElement() {
    return _FavoriteStatusProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FavoriteStatusProvider && other.mangaId == mangaId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, mangaId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin FavoriteStatusRef on AutoDisposeAsyncNotifierProviderRef<bool> {
  /// The parameter `mangaId` of this provider.
  int get mangaId;
}

class _FavoriteStatusProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<FavoriteStatus, bool>
    with FavoriteStatusRef {
  _FavoriteStatusProviderElement(super.provider);

  @override
  int get mangaId => (origin as FavoriteStatusProvider).mangaId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
