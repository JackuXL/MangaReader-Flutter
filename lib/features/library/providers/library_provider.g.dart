// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mangaTagsHash() => r'9dc45b8b0a150e22388de6ebc8709c1ffdbcd4a4';

/// See also [mangaTags].
@ProviderFor(mangaTags)
final mangaTagsProvider = AutoDisposeFutureProvider<List<String>>.internal(
  mangaTags,
  name: r'mangaTagsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$mangaTagsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef MangaTagsRef = AutoDisposeFutureProviderRef<List<String>>;
String _$libraryMangaHash() => r'62becd534f1d8e9190b851f353b876a1caff94ba';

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

/// See also [libraryManga].
@ProviderFor(libraryManga)
const libraryMangaProvider = LibraryMangaFamily();

/// See also [libraryManga].
class LibraryMangaFamily extends Family<AsyncValue<Page<Manga>>> {
  /// See also [libraryManga].
  const LibraryMangaFamily();

  /// See also [libraryManga].
  LibraryMangaProvider call({
    int page = 0,
  }) {
    return LibraryMangaProvider(
      page: page,
    );
  }

  @override
  LibraryMangaProvider getProviderOverride(
    covariant LibraryMangaProvider provider,
  ) {
    return call(
      page: provider.page,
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
  String? get name => r'libraryMangaProvider';
}

/// See also [libraryManga].
class LibraryMangaProvider extends AutoDisposeFutureProvider<Page<Manga>> {
  /// See also [libraryManga].
  LibraryMangaProvider({
    int page = 0,
  }) : this._internal(
          (ref) => libraryManga(
            ref as LibraryMangaRef,
            page: page,
          ),
          from: libraryMangaProvider,
          name: r'libraryMangaProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$libraryMangaHash,
          dependencies: LibraryMangaFamily._dependencies,
          allTransitiveDependencies:
              LibraryMangaFamily._allTransitiveDependencies,
          page: page,
        );

  LibraryMangaProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.page,
  }) : super.internal();

  final int page;

  @override
  Override overrideWith(
    FutureOr<Page<Manga>> Function(LibraryMangaRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LibraryMangaProvider._internal(
        (ref) => create(ref as LibraryMangaRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        page: page,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Page<Manga>> createElement() {
    return _LibraryMangaProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LibraryMangaProvider && other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin LibraryMangaRef on AutoDisposeFutureProviderRef<Page<Manga>> {
  /// The parameter `page` of this provider.
  int get page;
}

class _LibraryMangaProviderElement
    extends AutoDisposeFutureProviderElement<Page<Manga>> with LibraryMangaRef {
  _LibraryMangaProviderElement(super.provider);

  @override
  int get page => (origin as LibraryMangaProvider).page;
}

String _$userFavoritesHash() => r'8314eb977844b4d4433798396774df60a1510011';

/// See also [userFavorites].
@ProviderFor(userFavorites)
const userFavoritesProvider = UserFavoritesFamily();

/// See also [userFavorites].
class UserFavoritesFamily extends Family<AsyncValue<Page<Manga>>> {
  /// See also [userFavorites].
  const UserFavoritesFamily();

  /// See also [userFavorites].
  UserFavoritesProvider call({
    int page = 0,
  }) {
    return UserFavoritesProvider(
      page: page,
    );
  }

  @override
  UserFavoritesProvider getProviderOverride(
    covariant UserFavoritesProvider provider,
  ) {
    return call(
      page: provider.page,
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
  String? get name => r'userFavoritesProvider';
}

/// See also [userFavorites].
class UserFavoritesProvider extends AutoDisposeFutureProvider<Page<Manga>> {
  /// See also [userFavorites].
  UserFavoritesProvider({
    int page = 0,
  }) : this._internal(
          (ref) => userFavorites(
            ref as UserFavoritesRef,
            page: page,
          ),
          from: userFavoritesProvider,
          name: r'userFavoritesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$userFavoritesHash,
          dependencies: UserFavoritesFamily._dependencies,
          allTransitiveDependencies:
              UserFavoritesFamily._allTransitiveDependencies,
          page: page,
        );

  UserFavoritesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.page,
  }) : super.internal();

  final int page;

  @override
  Override overrideWith(
    FutureOr<Page<Manga>> Function(UserFavoritesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UserFavoritesProvider._internal(
        (ref) => create(ref as UserFavoritesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        page: page,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Page<Manga>> createElement() {
    return _UserFavoritesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UserFavoritesProvider && other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin UserFavoritesRef on AutoDisposeFutureProviderRef<Page<Manga>> {
  /// The parameter `page` of this provider.
  int get page;
}

class _UserFavoritesProviderElement
    extends AutoDisposeFutureProviderElement<Page<Manga>>
    with UserFavoritesRef {
  _UserFavoritesProviderElement(super.provider);

  @override
  int get page => (origin as UserFavoritesProvider).page;
}

String _$libraryFilterHash() => r'ed883b755172586750a0c99e8b6ed780fc4d013b';

/// See also [LibraryFilter].
@ProviderFor(LibraryFilter)
final libraryFilterProvider = AutoDisposeNotifierProvider<LibraryFilter,
    ({String? tag, String? sort})>.internal(
  LibraryFilter.new,
  name: r'libraryFilterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$libraryFilterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LibraryFilter = AutoDisposeNotifier<({String? tag, String? sort})>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
