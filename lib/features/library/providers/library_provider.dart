import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/manga.dart';
import '../../../core/network/models/page.dart';

part 'library_provider.g.dart';

// Filter state
@riverpod
class LibraryFilter extends _$LibraryFilter {
  @override
  ({String? tag, String? sort}) build() {
    return (tag: null, sort: null);
  }

  void setTag(String? tag) {
    state = (tag: tag, sort: state.sort);
  }

  void setSort(String? sort) {
    state = (tag: state.tag, sort: sort);
  }

  void reset() {
    state = (tag: null, sort: null);
  }
}

// Tags provider
@riverpod
Future<List<String>> mangaTags(MangaTagsRef ref) async {
  try {
    final response = await ref.watch(apiClientProvider).getTags();
    if (response.success && response.data != null) {
      return response.data!;
    }
    return [];
  } catch (e) {
    debugPrint('Failed to load tags: $e');
    return [];
  }
}

// Library manga provider with filtering
@riverpod
Future<Page<Manga>> libraryManga(LibraryMangaRef ref, {int page = 0}) async {
  final filter = ref.watch(libraryFilterProvider);
  final apiClient = ref.watch(apiClientProvider);

  if (filter.tag != null) {
    // Use tag-specific endpoint
    final response = await apiClient.getMangaByTag(
      filter.tag!,
      page: page,
      sort: filter.sort,
    );
    return response.data!;
  } else {
    // Use general manga endpoint
    final response = await apiClient.getAllManga(
      page: page,
      sort: filter.sort,
    );
    return response.data!;
  }
}

// Keep the old provider for backward compatibility
@riverpod
Future<Page<Manga>> userFavorites(UserFavoritesRef ref, {int page = 0}) async {
  final filter = ref.watch(libraryFilterProvider);
  final apiClient = ref.watch(apiClientProvider);

  if (filter.tag != null) {
    // Use tag-specific endpoint
    final response = await apiClient.getMangaByTag(
      filter.tag!,
      page: page,
      sort: filter.sort,
    );
    return response.data!;
  } else {
    // Use general manga endpoint
    final response = await apiClient.getAllManga(
      page: page,
      sort: filter.sort,
    );
    return response.data!;
  }
}
