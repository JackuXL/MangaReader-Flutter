import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/models/manga.dart';
import '../../../core/network/models/page.dart';
import '../repository/manga_repository.dart';

part 'home_providers.g.dart';

@riverpod
Future<Page<Manga>> popularManga(PopularMangaRef ref, {int page = 0}) {
  return ref.watch(mangaRepositoryProvider).getPopularManga(page: page);
}

@riverpod
Future<Page<Manga>> newManga(NewMangaRef ref, {int page = 0}) {
  return ref.watch(mangaRepositoryProvider).getNewManga(page: page);
}

@riverpod
Future<Page<Manga>> recommendedManga(RecommendedMangaRef ref, {int page = 0}) {
  return ref.watch(mangaRepositoryProvider).getRecommendedManga(page: page);
}

@riverpod
Future<Page<Manga>> searchManga(SearchMangaRef ref, String query, {int page = 0}) {
  if (query.isEmpty) return Future.value(const Page(totalPages: 0, totalElements: 0, first: true, last: true, size: 0, content: [], number: 0, numberOfElements: 0, empty: true));
  return ref.watch(mangaRepositoryProvider).searchManga(query, page: page);
}








