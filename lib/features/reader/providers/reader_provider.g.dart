// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reader_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$chapterDetailsHash() => r'cf32d584f51bcfc920d494c8cc4546b1aed4aee5';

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

/// See also [chapterDetails].
@ProviderFor(chapterDetails)
const chapterDetailsProvider = ChapterDetailsFamily();

/// See also [chapterDetails].
class ChapterDetailsFamily extends Family<AsyncValue<Chapter>> {
  /// See also [chapterDetails].
  const ChapterDetailsFamily();

  /// See also [chapterDetails].
  ChapterDetailsProvider call(
    int chapterId,
  ) {
    return ChapterDetailsProvider(
      chapterId,
    );
  }

  @override
  ChapterDetailsProvider getProviderOverride(
    covariant ChapterDetailsProvider provider,
  ) {
    return call(
      provider.chapterId,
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
  String? get name => r'chapterDetailsProvider';
}

/// See also [chapterDetails].
class ChapterDetailsProvider extends AutoDisposeFutureProvider<Chapter> {
  /// See also [chapterDetails].
  ChapterDetailsProvider(
    int chapterId,
  ) : this._internal(
          (ref) => chapterDetails(
            ref as ChapterDetailsRef,
            chapterId,
          ),
          from: chapterDetailsProvider,
          name: r'chapterDetailsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$chapterDetailsHash,
          dependencies: ChapterDetailsFamily._dependencies,
          allTransitiveDependencies:
              ChapterDetailsFamily._allTransitiveDependencies,
          chapterId: chapterId,
        );

  ChapterDetailsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.chapterId,
  }) : super.internal();

  final int chapterId;

  @override
  Override overrideWith(
    FutureOr<Chapter> Function(ChapterDetailsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ChapterDetailsProvider._internal(
        (ref) => create(ref as ChapterDetailsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        chapterId: chapterId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Chapter> createElement() {
    return _ChapterDetailsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChapterDetailsProvider && other.chapterId == chapterId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, chapterId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ChapterDetailsRef on AutoDisposeFutureProviderRef<Chapter> {
  /// The parameter `chapterId` of this provider.
  int get chapterId;
}

class _ChapterDetailsProviderElement
    extends AutoDisposeFutureProviderElement<Chapter> with ChapterDetailsRef {
  _ChapterDetailsProviderElement(super.provider);

  @override
  int get chapterId => (origin as ChapterDetailsProvider).chapterId;
}

String _$currentChapterHash() => r'5b6727ef1f85153632a98dbe0dc9015608f67966';

abstract class _$CurrentChapter
    extends BuildlessAutoDisposeAsyncNotifier<Chapter?> {
  late final int initialChapterId;

  FutureOr<Chapter?> build(
    int initialChapterId,
  );
}

/// See also [CurrentChapter].
@ProviderFor(CurrentChapter)
const currentChapterProvider = CurrentChapterFamily();

/// See also [CurrentChapter].
class CurrentChapterFamily extends Family<AsyncValue<Chapter?>> {
  /// See also [CurrentChapter].
  const CurrentChapterFamily();

  /// See also [CurrentChapter].
  CurrentChapterProvider call(
    int initialChapterId,
  ) {
    return CurrentChapterProvider(
      initialChapterId,
    );
  }

  @override
  CurrentChapterProvider getProviderOverride(
    covariant CurrentChapterProvider provider,
  ) {
    return call(
      provider.initialChapterId,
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
  String? get name => r'currentChapterProvider';
}

/// See also [CurrentChapter].
class CurrentChapterProvider
    extends AutoDisposeAsyncNotifierProviderImpl<CurrentChapter, Chapter?> {
  /// See also [CurrentChapter].
  CurrentChapterProvider(
    int initialChapterId,
  ) : this._internal(
          () => CurrentChapter()..initialChapterId = initialChapterId,
          from: currentChapterProvider,
          name: r'currentChapterProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$currentChapterHash,
          dependencies: CurrentChapterFamily._dependencies,
          allTransitiveDependencies:
              CurrentChapterFamily._allTransitiveDependencies,
          initialChapterId: initialChapterId,
        );

  CurrentChapterProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.initialChapterId,
  }) : super.internal();

  final int initialChapterId;

  @override
  FutureOr<Chapter?> runNotifierBuild(
    covariant CurrentChapter notifier,
  ) {
    return notifier.build(
      initialChapterId,
    );
  }

  @override
  Override overrideWith(CurrentChapter Function() create) {
    return ProviderOverride(
      origin: this,
      override: CurrentChapterProvider._internal(
        () => create()..initialChapterId = initialChapterId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        initialChapterId: initialChapterId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<CurrentChapter, Chapter?>
      createElement() {
    return _CurrentChapterProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CurrentChapterProvider &&
        other.initialChapterId == initialChapterId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, initialChapterId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CurrentChapterRef on AutoDisposeAsyncNotifierProviderRef<Chapter?> {
  /// The parameter `initialChapterId` of this provider.
  int get initialChapterId;
}

class _CurrentChapterProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<CurrentChapter, Chapter?>
    with CurrentChapterRef {
  _CurrentChapterProviderElement(super.provider);

  @override
  int get initialChapterId =>
      (origin as CurrentChapterProvider).initialChapterId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
