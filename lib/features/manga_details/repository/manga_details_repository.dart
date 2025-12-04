import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/manga.dart';
import '../../../core/network/models/chapter.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/storage/entities/manga_entity.dart';
import '../../../core/storage/entities/chapter_entity.dart';

class MangaDetailsRepository {
  final ApiClient _apiClient;
  final Future<Isar> _isarFuture;

  MangaDetailsRepository(this._apiClient, this._isarFuture);

  Future<Manga> getMangaDetails(int id) async {
    try {
      final response = await _apiClient.getMangaById(id);
      return response.data!;
    } catch (e) {
      // Fallback to local storage
      final isar = await _isarFuture;
      final entity = await isar.mangaEntitys.filter().mangaIdEqualTo(id).findFirst();
      if (entity != null) {
        return Manga(
          id: entity.mangaId,
          title: entity.title,
          description: entity.description,
          author: entity.author,
          coverImageUrl: entity.coverImageUrl,
          isFinish: "0", // Default or stored? Entity doesn't store isFinish yet.
          // Add other fields if added to entity
        );
      }
      rethrow;
    }
  }

  Future<List<Chapter>> getChapters(int mangaId) async {
    try {
      final response = await _apiClient.getChaptersByMangaId(mangaId);
      return response.data!;
    } catch (e) {
       // Fallback
       final isar = await _isarFuture;
       final entities = await isar.chapterEntitys
           .filter()
           .mangaIdEqualTo(mangaId)
           .sortByChapterNumberDesc() // Default sort?
           .findAll();
           
       if (entities.isNotEmpty) {
         return entities.map((e) => Chapter(
           id: e.chapterId,
           mangaId: e.mangaId,
           title: e.title,
           chapterNumber: e.chapterNumber,
           // pageUrls might be null in entity if not fully detailed
         )).toList();
       }
       rethrow;
    }
  }

  Future<List<Manga>> getRelatedManga(int id) async {
    try {
      final response = await _apiClient.getRelatedManga(id);
      return response.data!;
    } catch (e) {
      return []; // Return empty for related if offline
    }
  }

  Future<bool> isFavorite(int mangaId) async {
    try {
      final response = await _apiClient.isFavorite(mangaId);
      return response.data == true;
    } catch (e) {
       final isar = await _isarFuture;
       final entity = await isar.mangaEntitys.filter().mangaIdEqualTo(mangaId).findFirst();
       return entity?.isFavorite ?? false;
    }
  }

  Future<void> addFavorite(int mangaId) async {
    await _apiClient.addFavorite(mangaId);
    // Also update local
    final isar = await _isarFuture;
    await isar.writeTxn(() async {
       final entity = await isar.mangaEntitys.filter().mangaIdEqualTo(mangaId).findFirst();
       if (entity != null) {
         entity.isFavorite = true;
         await isar.mangaEntitys.put(entity);
       }
    });
  }

  Future<void> removeFavorite(int mangaId) async {
    await _apiClient.removeFavorite(mangaId);
    // Also update local
    final isar = await _isarFuture;
    await isar.writeTxn(() async {
       final entity = await isar.mangaEntitys.filter().mangaIdEqualTo(mangaId).findFirst();
       if (entity != null) {
         entity.isFavorite = false;
         await isar.mangaEntitys.put(entity);
       }
    });
  }
}

final mangaDetailsRepositoryProvider = Provider<MangaDetailsRepository>((ref) {
  return MangaDetailsRepository(
    ref.watch(apiClientProvider),
    ref.watch(isarProvider),
  );
});
