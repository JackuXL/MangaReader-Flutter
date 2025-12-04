// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$popularMangaHash() => r'1ab4bc8b6950c37477554021251fb70cbb4299c3';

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

/// See also [popularManga].
@ProviderFor(popularManga)
const popularMangaProvider = PopularMangaFamily();

/// See also [popularManga].
class PopularMangaFamily extends Family<AsyncValue<Page<Manga>>> {
  /// See also [popularManga].
  const PopularMangaFamily();

  /// See also [popularManga].
  PopularMangaProvider call({
    int page = 0,
  }) {
    return PopularMangaProvider(
      page: page,
    );
  }

  @override
  PopularMangaProvider getProviderOverride(
    covariant PopularMangaProvider provider,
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
  String? get name => r'popularMangaProvider';
}

/// See also [popularManga].
class PopularMangaProvider extends AutoDisposeFutureProvider<Page<Manga>> {
  /// See also [popularManga].
  PopularMangaProvider({
    int page = 0,
  }) : this._internal(
          (ref) => popularManga(
            ref as PopularMangaRef,
            page: page,
          ),
          from: popularMangaProvider,
          name: r'popularMangaProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$popularMangaHash,
          dependencies: PopularMangaFamily._dependencies,
          allTransitiveDependencies:
              PopularMangaFamily._allTransitiveDependencies,
          page: page,
        );

  PopularMangaProvider._internal(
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
    FutureOr<Page<Manga>> Function(PopularMangaRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PopularMangaProvider._internal(
        (ref) => create(ref as PopularMangaRef),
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
    return _PopularMangaProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PopularMangaProvider && other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin PopularMangaRef on AutoDisposeFutureProviderRef<Page<Manga>> {
  /// The parameter `page` of this provider.
  int get page;
}

class _PopularMangaProviderElement
    extends AutoDisposeFutureProviderElement<Page<Manga>> with PopularMangaRef {
  _PopularMangaProviderElement(super.provider);

  @override
  int get page => (origin as PopularMangaProvider).page;
}

String _$newMangaHash() => r'4430453dfa735864a7c4850e29a3aff6579be0e0';

/// See also [newManga].
@ProviderFor(newManga)
const newMangaProvider = NewMangaFamily();

/// See also [newManga].
class NewMangaFamily extends Family<AsyncValue<Page<Manga>>> {
  /// See also [newManga].
  const NewMangaFamily();

  /// See also [newManga].
  NewMangaProvider call({
    int page = 0,
  }) {
    return NewMangaProvider(
      page: page,
    );
  }

  @override
  NewMangaProvider getProviderOverride(
    covariant NewMangaProvider provider,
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
  String? get name => r'newMangaProvider';
}

/// See also [newManga].
class NewMangaProvider extends AutoDisposeFutureProvider<Page<Manga>> {
  /// See also [newManga].
  NewMangaProvider({
    int page = 0,
  }) : this._internal(
          (ref) => newManga(
            ref as NewMangaRef,
            page: page,
          ),
          from: newMangaProvider,
          name: r'newMangaProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$newMangaHash,
          dependencies: NewMangaFamily._dependencies,
          allTransitiveDependencies: NewMangaFamily._allTransitiveDependencies,
          page: page,
        );

  NewMangaProvider._internal(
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
    FutureOr<Page<Manga>> Function(NewMangaRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: NewMangaProvider._internal(
        (ref) => create(ref as NewMangaRef),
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
    return _NewMangaProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is NewMangaProvider && other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin NewMangaRef on AutoDisposeFutureProviderRef<Page<Manga>> {
  /// The parameter `page` of this provider.
  int get page;
}

class _NewMangaProviderElement
    extends AutoDisposeFutureProviderElement<Page<Manga>> with NewMangaRef {
  _NewMangaProviderElement(super.provider);

  @override
  int get page => (origin as NewMangaProvider).page;
}

String _$recommendedMangaHash() => r'50ff8ab2e3c2b99c4d66041475d8f641bfcf5ea5';

/// See also [recommendedManga].
@ProviderFor(recommendedManga)
const recommendedMangaProvider = RecommendedMangaFamily();

/// See also [recommendedManga].
class RecommendedMangaFamily extends Family<AsyncValue<Page<Manga>>> {
  /// See also [recommendedManga].
  const RecommendedMangaFamily();

  /// See also [recommendedManga].
  RecommendedMangaProvider call({
    int page = 0,
  }) {
    return RecommendedMangaProvider(
      page: page,
    );
  }

  @override
  RecommendedMangaProvider getProviderOverride(
    covariant RecommendedMangaProvider provider,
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
  String? get name => r'recommendedMangaProvider';
}

/// See also [recommendedManga].
class RecommendedMangaProvider extends AutoDisposeFutureProvider<Page<Manga>> {
  /// See also [recommendedManga].
  RecommendedMangaProvider({
    int page = 0,
  }) : this._internal(
          (ref) => recommendedManga(
            ref as RecommendedMangaRef,
            page: page,
          ),
          from: recommendedMangaProvider,
          name: r'recommendedMangaProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$recommendedMangaHash,
          dependencies: RecommendedMangaFamily._dependencies,
          allTransitiveDependencies:
              RecommendedMangaFamily._allTransitiveDependencies,
          page: page,
        );

  RecommendedMangaProvider._internal(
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
    FutureOr<Page<Manga>> Function(RecommendedMangaRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecommendedMangaProvider._internal(
        (ref) => create(ref as RecommendedMangaRef),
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
    return _RecommendedMangaProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecommendedMangaProvider && other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin RecommendedMangaRef on AutoDisposeFutureProviderRef<Page<Manga>> {
  /// The parameter `page` of this provider.
  int get page;
}

class _RecommendedMangaProviderElement
    extends AutoDisposeFutureProviderElement<Page<Manga>>
    with RecommendedMangaRef {
  _RecommendedMangaProviderElement(super.provider);

  @override
  int get page => (origin as RecommendedMangaProvider).page;
}

String _$searchMangaHash() => r'1586c8091abe0fd6304ca8e282a85adc8dfaf9d5';

/// See also [searchManga].
@ProviderFor(searchManga)
const searchMangaProvider = SearchMangaFamily();

/// See also [searchManga].
class SearchMangaFamily extends Family<AsyncValue<Page<Manga>>> {
  /// See also [searchManga].
  const SearchMangaFamily();

  /// See also [searchManga].
  SearchMangaProvider call(
    String query, {
    int page = 0,
  }) {
    return SearchMangaProvider(
      query,
      page: page,
    );
  }

  @override
  SearchMangaProvider getProviderOverride(
    covariant SearchMangaProvider provider,
  ) {
    return call(
      provider.query,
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
  String? get name => r'searchMangaProvider';
}

/// See also [searchManga].
class SearchMangaProvider extends AutoDisposeFutureProvider<Page<Manga>> {
  /// See also [searchManga].
  SearchMangaProvider(
    String query, {
    int page = 0,
  }) : this._internal(
          (ref) => searchManga(
            ref as SearchMangaRef,
            query,
            page: page,
          ),
          from: searchMangaProvider,
          name: r'searchMangaProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$searchMangaHash,
          dependencies: SearchMangaFamily._dependencies,
          allTransitiveDependencies:
              SearchMangaFamily._allTransitiveDependencies,
          query: query,
          page: page,
        );

  SearchMangaProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.query,
    required this.page,
  }) : super.internal();

  final String query;
  final int page;

  @override
  Override overrideWith(
    FutureOr<Page<Manga>> Function(SearchMangaRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SearchMangaProvider._internal(
        (ref) => create(ref as SearchMangaRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        query: query,
        page: page,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Page<Manga>> createElement() {
    return _SearchMangaProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SearchMangaProvider &&
        other.query == query &&
        other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, query.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin SearchMangaRef on AutoDisposeFutureProviderRef<Page<Manga>> {
  /// The parameter `query` of this provider.
  String get query;

  /// The parameter `page` of this provider.
  int get page;
}

class _SearchMangaProviderElement
    extends AutoDisposeFutureProviderElement<Page<Manga>> with SearchMangaRef {
  _SearchMangaProviderElement(super.provider);

  @override
  String get query => (origin as SearchMangaProvider).query;
  @override
  int get page => (origin as SearchMangaProvider).page;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
