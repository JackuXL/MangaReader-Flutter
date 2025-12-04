import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/manga.dart';

part 'favorites_provider.g.dart';

@Riverpod(keepAlive: true)
class FavoritesNotifier extends _$FavoritesNotifier {
  int _page = 0;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  @override
  Future<List<Manga>> build() async {
    _page = 0;
    _hasMore = true;
    return _fetchPage(0);
  }

  Future<List<Manga>> _fetchPage(int page) async {
    try {
      final response = await ref.read(apiClientProvider).getUserFavorites(page: page);
      if (response.success && response.data != null) {
        _hasMore = !response.data!.last;
        return response.data!.content;
      } else {
        throw Exception(response.message ?? 'Failed to load favorites');
      }
    } on DioException catch (e) {
      // Handle 403 (Forbidden) - user not authenticated
      if (e.response?.statusCode == 403) {
        debugPrint('Favorites: User not authenticated (403)');
        _hasMore = false;
        return [];
      }
      rethrow;
    }
  }

  Future<void> loadMore() async {
    if (!_hasMore || _isLoadingMore || state.isLoading) return;
    _isLoadingMore = true;

    try {
      final newItems = await _fetchPage(_page + 1);
      _page++;
      final currentList = state.value ?? [];
      state = AsyncValue.data([...currentList, ...newItems]);
    } catch (e) {
      // Handle error silently or show snackbar if possible (but provider shouldn't ref UI)
      // We just don't update state
    } finally {
      _isLoadingMore = false;
    }
  }
  
  Future<void> deleteSelected(Set<int> ids) async {
    for (final id in ids) {
      await ref.read(apiClientProvider).removeFavorite(id);
    }
    // Refresh completely to ensure sync
    ref.invalidateSelf();
  }
}
