import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/manga.dart';
import '../../../core/network/models/page.dart';

class MangaRepository {
  final ApiClient _apiClient;

  MangaRepository(this._apiClient);

  Future<Page<Manga>> getPopularManga({int page = 0, int size = 20}) async {
    final response = await _apiClient.getPopularManga(page: page, size: size);
    return response.data!;
  }

  Future<Page<Manga>> getNewManga({int page = 0, int size = 20}) async {
    final response = await _apiClient.getNewManga(page: page, size: size);
    return response.data!;
  }

  Future<Page<Manga>> getRecommendedManga({int page = 0, int size = 20}) async {
    final response = await _apiClient.getRecommendedManga(page: page, size: size);
    return response.data!;
  }

  Future<Page<Manga>> searchManga(String keyword, {int page = 0, int size = 20}) async {
    final response = await _apiClient.searchManga(keyword, page: page, size: size);
    return response.data!;
  }
}

final mangaRepositoryProvider = Provider<MangaRepository>((ref) {
  return MangaRepository(ref.watch(apiClientProvider));
});








