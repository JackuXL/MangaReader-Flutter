import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/chapter.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/storage/entities/chapter_entity.dart';

class ReaderRepository {
  final ApiClient _apiClient;
  final Future<Isar> _isarFuture;

  ReaderRepository(this._apiClient, this._isarFuture);

  Future<Chapter> getChapter(int chapterId) async {
    final isar = await _isarFuture;
    final localChapter = await isar.chapterEntitys.filter()
        .chapterIdEqualTo(chapterId)
        .isDownloadedEqualTo(true)
        .findFirst();

    if (localChapter != null && localChapter.localPagePaths != null) {
      final appDir = await getApplicationDocumentsDirectory();
      final resolvedPaths = localChapter.localPagePaths!.map((path) {
         if (path.startsWith('/')) {
             // Try to rescue invalid absolute paths (iOS container change)
             if (path.contains('/manga/')) {
                 final index = path.indexOf('/manga/');
                 final relative = path.substring(index + 1);
                 return '${appDir.path}/$relative';
             }
             return path; 
         }
         return '${appDir.path}/$path';
      }).toList();

      return Chapter(
        id: localChapter.chapterId,
        mangaId: localChapter.mangaId,
        title: localChapter.title,
        chapterNumber: localChapter.chapterNumber,
        pageUrls: resolvedPaths, 
      );
    }

    final response = await _apiClient.getChapterById(chapterId);
    return response.data!;
  }

  Future<List<Chapter>> getChaptersForManga(int mangaId) async {
     // We could also mix local and remote here, but for now stick to remote or maybe just remote for list
    final response = await _apiClient.getChaptersByMangaId(mangaId);
    return response.data!;
  }
}

final readerRepositoryProvider = Provider<ReaderRepository>((ref) {
  return ReaderRepository(
    ref.watch(apiClientProvider),
    ref.watch(isarProvider),
  );
});
