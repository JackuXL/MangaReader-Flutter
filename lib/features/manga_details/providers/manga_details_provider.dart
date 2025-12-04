import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/models/manga.dart';
import '../../../core/network/models/chapter.dart';
import '../repository/manga_details_repository.dart';

part 'manga_details_provider.g.dart';

@riverpod
Future<Manga> mangaDetails(MangaDetailsRef ref, int id) {
  return ref.watch(mangaDetailsRepositoryProvider).getMangaDetails(id);
}

@riverpod
Future<List<Chapter>> mangaChapters(MangaChaptersRef ref, int mangaId) {
  return ref.watch(mangaDetailsRepositoryProvider).getChapters(mangaId);
}

@riverpod
Future<List<Manga>> relatedManga(RelatedMangaRef ref, int id) {
  return ref.watch(mangaDetailsRepositoryProvider).getRelatedManga(id);
}

@riverpod
class FavoriteStatus extends _$FavoriteStatus {
  @override
  Future<bool> build(int mangaId) {
    return ref.read(mangaDetailsRepositoryProvider).isFavorite(mangaId);
  }

  /// Toggle favorite status. Returns true if added to favorites, false if removed.
  /// Returns null if there was an error.
  Future<bool?> toggle() async {
    final isFav = state.valueOrNull ?? false;
    state = const AsyncValue.loading();
    try {
      if (isFav) {
        await ref.read(mangaDetailsRepositoryProvider).removeFavorite(mangaId);
        state = const AsyncValue.data(false);
        return false;
      } else {
        await ref.read(mangaDetailsRepositoryProvider).addFavorite(mangaId);
        state = const AsyncValue.data(true);
        return true;
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }
}








