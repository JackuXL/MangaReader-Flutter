import 'dart:io';
import 'package:dio/dio.dart';
import 'package:logging/logging.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/network/api_client.dart';
import '../../core/network/dio_provider.dart';
import '../../core/storage/local_storage.dart';
import '../../core/storage/entities/chapter_entity.dart';
import '../../core/storage/entities/manga_entity.dart';

part 'download_manager.g.dart';

enum DownloadStatus {
  preparing, // Fetching chapter info
  pending,
  downloading,
  completed,
  error,
  paused, // Not used yet but good for future
}

class DownloadTask {
  final int mangaId;
  final int chapterId;
  final String title;
  final String mangaTitle;
  final double progress; // 0.0 to 1.0
  final bool isError;
  final DownloadStatus status;
  final int totalPages;
  final int downloadedPages;

  const DownloadTask({
    required this.mangaId,
    required this.chapterId,
    required this.title,
    required this.mangaTitle,
    this.progress = 0.0,
    this.isError = false,
    this.status = DownloadStatus.pending,
    this.totalPages = 0,
    this.downloadedPages = 0,
  });

  DownloadTask copyWith({
    double? progress,
    bool? isError,
    DownloadStatus? status,
    int? totalPages,
    int? downloadedPages,
  }) {
    return DownloadTask(
      mangaId: mangaId,
      chapterId: chapterId,
      title: title,
      mangaTitle: mangaTitle,
      progress: progress ?? this.progress,
      isError: isError ?? this.isError,
      status: status ?? this.status,
      totalPages: totalPages ?? this.totalPages,
      downloadedPages: downloadedPages ?? this.downloadedPages,
    );
  }
}

@Riverpod(keepAlive: true)
class DownloadManager extends _$DownloadManager {
  // Keep track of cancel tokens outside of state to avoid immutability issues and rebuilding
  final Map<int, CancelToken> _cancelTokens = {};

  @override
  Map<int, DownloadTask> build() {
    ref.onDispose(() {
      // Cancel all on dispose? Usually keepAlive is true so it won't dispose easily.
      for (var token in _cancelTokens.values) {
        token.cancel();
      }
    });
    return {};
  }

  Future<void> cancelDownload(int chapterId) async {
    if (_cancelTokens.containsKey(chapterId)) {
      _cancelTokens[chapterId]?.cancel('User cancelled');
      _cancelTokens.remove(chapterId);
    }

    // Remove from state
    final newState = {...state};
    newState.remove(chapterId);
    state = newState;
  }

  Future<void> downloadChapter(int mangaId, int chapterId,
      {String? chapterTitle, String? mangaTitle}) async {
    if (state.containsKey(chapterId)) return;

    final apiClient = ref.read(apiClientProvider);
    final isar = await ref.read(isarProvider);
    final cancelToken = CancelToken();
    _cancelTokens[chapterId] = cancelToken;

    // Show preparing status immediately
    state = {
      ...state,
      chapterId: DownloadTask(
        mangaId: mangaId,
        chapterId: chapterId,
        title: chapterTitle ?? '...',
        mangaTitle: mangaTitle ?? '...',
        status: DownloadStatus.preparing,
      ),
    };

    try {
      // 1. Get details
      final chapterRes = await apiClient.getChapterById(chapterId);
      final chapterData = chapterRes.data!;
      final title = chapterData.title;
      final totalPages = chapterData.pageUrls?.length ?? 0;

      // Fetch and Save Manga Details Immediately
      final mangaRes = await apiClient.getMangaById(mangaId);
      final mangaData = mangaRes.data!;

      // Prepare directory for manga (used for cover and chapters)
      final appDir = await getApplicationDocumentsDirectory();
      final mangaDir = Directory('${appDir.path}/manga/$mangaId');
      if (!await mangaDir.exists()) {
        await mangaDir.create(recursive: true);
      }

      // Download Cover if needed
      String? localCoverPath;
      if (mangaData.coverImageUrl != null) {
        try {
          final ext = mangaData.coverImageUrl!.split('.').last.split('?').first;
          final fileName = 'cover.$ext';
          final relativePath = 'manga/$mangaId/$fileName';
          final savePath = '${appDir.path}/$relativePath';
          final file = File(savePath);

          if (await file.exists()) {
            localCoverPath = relativePath;
          } else {
            // Use a separate Dio instance or the provider but careful with interceptors if they block
            await ref
                .read(dioProvider)
                .download(mangaData.coverImageUrl!, savePath);
            localCoverPath = relativePath;
          }
        } catch (e) {
          Logger('DownloadManager').warning('Failed to download cover', e);
        }
      }

      await isar.writeTxn(() async {
        final existingManga = await isar.mangaEntitys
            .filter()
            .mangaIdEqualTo(mangaId)
            .findFirst();

        final mangaToSave = existingManga ?? MangaEntity();
        mangaToSave
          ..mangaId = mangaData.id
          ..title = mangaData.title
          ..coverImageUrl = mangaData.coverImageUrl
          ..author = mangaData.author
          ..description = mangaData.description
          ..localCoverPath = localCoverPath ??
              existingManga?.localCoverPath; // Keep existing if download failed

        await isar.mangaEntitys.put(mangaToSave);
      });

      // Add task
      state = {
        ...state,
        chapterId: DownloadTask(
          mangaId: mangaId,
          chapterId: chapterId,
          title: title,
          mangaTitle: mangaData.title,
          status: DownloadStatus.downloading,
          totalPages: totalPages,
        ),
      };

      // 2. Prepare directories
      final chapterDir = Directory('${mangaDir.path}/$chapterId');
      if (!await chapterDir.exists()) {
        await chapterDir.create(recursive: true);
      }

      final localPaths = <String>[];
      final dio = ref.read(dioProvider);

      // 3. Download pages
      if (chapterData.pageUrls != null) {
        for (int i = 0; i < totalPages; i++) {
          if (cancelToken.isCancelled)
            throw DioException(
                requestOptions: RequestOptions(),
                type: DioExceptionType.cancel);

          final url = chapterData.pageUrls![i];
          final ext = url.split('.').last.split('?').first;
          final fileName = '$i.$ext';
          final relativePath = 'manga/$mangaId/$chapterId/$fileName';
          final savePath = '${appDir.path}/$relativePath';

          await dio.download(
            url,
            savePath,
            cancelToken: cancelToken,
            onReceiveProgress: (received, total) {
              // We could update granular progress here but per-page is usually enough
            },
          );
          localPaths.add(relativePath); // Store relative path

          // Update progress
          final downloaded = i + 1;
          final progress = downloaded / totalPages;

          if (state.containsKey(chapterId)) {
            state = {
              ...state,
              chapterId: state[chapterId]!.copyWith(
                progress: progress,
                downloadedPages: downloaded,
              ),
            };
          }
        }
      }

      // 4. Save to Isar
      if (cancelToken.isCancelled) return;

      await isar.writeTxn(() async {
        // Manga already saved at start, but ensuring it exists doesn't hurt,
        // though we can skip manga save here or just ensure Chapter is saved.
        // We still need mangaData for chapter entity references if we strictly followed previous logic,
        // but we have mangaData from earlier scope.

        final existingChapter = await isar.chapterEntitys
            .filter()
            .chapterIdEqualTo(chapterId)
            .findFirst();
        final chapterEntity = existingChapter ?? ChapterEntity();

        chapterEntity
          ..chapterId = chapterData.id
          ..mangaId = mangaData.id
          ..title = chapterData.title
          ..chapterNumber = chapterData.chapterNumber
          ..pageUrls = chapterData.pageUrls
          ..localPagePaths = localPaths
          ..isDownloaded = true;

        await isar.chapterEntitys.put(chapterEntity);
      });

      // Remove task on success
      _cancelTokens.remove(chapterId);
      final newState = {...state};
      newState.remove(chapterId);
      state = newState;
    } catch (e) {
      _cancelTokens.remove(chapterId);
      if (e is DioException && e.type == DioExceptionType.cancel) {
        // Cancelled, already removed from state in cancelDownload
        return;
      }

      Logger('DownloadManager').severe('Download failed', e);
      if (state.containsKey(chapterId)) {
        state = {
          ...state,
          chapterId: state[chapterId]!.copyWith(
            isError: true,
            status: DownloadStatus.error,
          ),
        };
      }
    }
  }

  Future<void> retryDownload(int chapterId) async {
    final task = state[chapterId];
    if (task == null) return;

    // Remove from state first
    final newState = {...state};
    newState.remove(chapterId);
    state = newState;

    // Retry download with existing info
    await downloadChapter(task.mangaId, chapterId,
        chapterTitle: task.title, mangaTitle: task.mangaTitle);
  }

  Future<bool> isChapterDownloaded(int chapterId) async {
    final isar = await ref.read(isarProvider);
    final count = await isar.chapterEntitys
        .filter()
        .chapterIdEqualTo(chapterId)
        .isDownloadedEqualTo(true)
        .count();
    return count > 0;
  }

  Future<void> deleteChapter(int chapterId) async {
    final isar = await ref.read(isarProvider);
    final chapter = await isar.chapterEntitys
        .filter()
        .chapterIdEqualTo(chapterId)
        .findFirst();

    if (chapter != null) {
      // Delete files
      if (chapter.localPagePaths != null) {
        for (final path in chapter.localPagePaths!) {
          final file = File(path);
          if (await file.exists()) {
            await file.delete();
          }
        }
        // Also try to delete the directory if empty
        if (chapter.localPagePaths!.isNotEmpty) {
          final dir = File(chapter.localPagePaths!.first).parent;
          if (await dir.exists() && (await dir.list().isEmpty)) {
            await dir.delete();
          }
        }
      }

      // Delete from Isar
      await isar.writeTxn(() async {
        await isar.chapterEntitys.delete(chapter.id);
      });

      // Force refresh of providers if needed?
      // Providers watching Isar stream will auto-update.
    }
  }

  Future<void> deleteManga(int mangaId) async {
    final isar = await ref.read(isarProvider);

    // Cancel any active downloads for this manga
    final activeTaskIds = state.values
        .where((t) => t.mangaId == mangaId)
        .map((t) => t.chapterId)
        .toList();

    for (final cid in activeTaskIds) {
      await cancelDownload(cid);
    }

    // Find all chapters
    final chapters =
        await isar.chapterEntitys.filter().mangaIdEqualTo(mangaId).findAll();

    // Delete files
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final mangaDir = Directory('${appDir.path}/manga/$mangaId');
      if (await mangaDir.exists()) {
        await mangaDir.delete(recursive: true);
      }
    } catch (e) {
      Logger('DownloadManager').warning('Failed to delete manga directory', e);
    }

    // Update Isar
    await isar.writeTxn(() async {
      // Delete all chapters
      final chapterIds = chapters.map((c) => c.id).toList();
      await isar.chapterEntitys.deleteAll(chapterIds);

      // Update MangaEntity to remove localCoverPath
      final manga =
          await isar.mangaEntitys.filter().mangaIdEqualTo(mangaId).findFirst();
      if (manga != null) {
        manga.localCoverPath = null;
        await isar.mangaEntitys.put(manga);
      }
    });
  }
}
