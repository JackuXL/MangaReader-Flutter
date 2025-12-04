import 'dart:io';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:isar/isar.dart';
import '../../../../core/storage/entities/chapter_entity.dart';
import '../../../../core/storage/entities/manga_entity.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/widgets/error_view.dart';
import '../download_manager.dart';

final downloadedMangaProvider =
    FutureProvider.autoDispose<List<MangaEntity>>((ref) async {
  final isar = await ref.watch(isarProvider);
  final downloadedChapters =
      await isar.chapterEntitys.filter().isDownloadedEqualTo(true).findAll();

  final mangaIds = downloadedChapters.map((c) => c.mangaId).toSet().toList();

  if (mangaIds.isEmpty) return [];

  final mangas = await isar.mangaEntitys
      .filter()
      .anyOf(mangaIds, (q, id) => q.mangaIdEqualTo(id))
      .findAll();

  return mangas;
});

class DownloadsScreen extends ConsumerWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final downloadsAsync = ref.watch(downloadedMangaProvider);
    final activeTasks = ref.watch(downloadManagerProvider);
    final manager = ref.read(downloadManagerProvider.notifier);

    final appDirAsync = ref.watch(appBaseDirProvider);

    // Refresh list when downloads complete
    ref.listen(downloadManagerProvider, (previous, next) {
      if (previous != null && previous.length > next.length) {
        ref.invalidate(downloadedMangaProvider);
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(l10n.downloads)),
      body: Column(
        children: [
          // Warning Banner
          Container(
            width: double.infinity,
            color: Colors.blue.shade100,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.blue, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.noBackgroundDownload,
                    style: TextStyle(color: Colors.blue.shade900, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // Active Downloads Section
          if (activeTasks.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.activeDownloads,
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ...activeTasks.values.map((task) {
                    String statusText;
                    bool isPreparing = false;
                    switch (task.status) {
                      case DownloadStatus.preparing:
                        statusText = l10n.preparing;
                        isPreparing = true;
                        break;
                      case DownloadStatus.pending:
                        statusText = l10n.queued;
                        break;
                      case DownloadStatus.downloading:
                        statusText =
                            '${l10n.downloading} (${task.downloadedPages}/${task.totalPages})';
                        break;
                      case DownloadStatus.completed:
                        statusText = l10n.completed;
                        break;
                      case DownloadStatus.error:
                        statusText = l10n.error;
                        break;
                      default:
                        statusText = '';
                    }

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Text(
                                      '${task.mangaTitle} - ${task.title}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium)),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (task.isError)
                                    IconButton(
                                      icon: const Icon(Icons.refresh,
                                          size: 16, color: Colors.blue),
                                      onPressed: () =>
                                          manager.retryDownload(task.chapterId),
                                      visualDensity: VisualDensity.compact,
                                      tooltip: l10n.retry,
                                    ),
                                  IconButton(
                                    icon: const Icon(Icons.close, size: 16),
                                    onPressed: () =>
                                        manager.cancelDownload(task.chapterId),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (isPreparing)
                                    const Padding(
                                      padding: EdgeInsets.only(right: 8),
                                      child: SizedBox(
                                        width: 12,
                                        height: 12,
                                        child: CircularProgressIndicator(
                                            strokeWidth: 2),
                                      ),
                                    ),
                                  Text(
                                    statusText,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color:
                                              task.isError ? Colors.red : null,
                                        ),
                                  ),
                                ],
                              ),
                              if (!isPreparing)
                                Text('${(task.progress * 100).toInt()}%',
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                          const SizedBox(height: 4),
                          if (isPreparing)
                            const LinearProgressIndicator()
                          else
                            LinearProgressIndicator(
                              value: task.progress,
                              backgroundColor: Colors.grey[300],
                              color: task.isError
                                  ? Colors.red
                                  : Theme.of(context).primaryColor,
                            ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],

          // Completed Downloads List
          Expanded(
            child: downloadsAsync.when(
              data: (mangas) {
                if (mangas.isEmpty && activeTasks.isEmpty) {
                  return Center(child: Text(l10n.noMangaFound));
                }
                if (mangas.isEmpty) return const SizedBox();

                final appDir = appDirAsync.valueOrNull;

                return ListView.builder(
                  itemCount: mangas.length,
                  itemBuilder: (context, index) {
                    final manga = mangas[index];

                    File? localCoverFile;
                    if (manga.localCoverPath != null && appDir != null) {
                      final path = manga.localCoverPath!;
                      if (path.startsWith('/')) {
                        if (path.contains('/manga/')) {
                          final index = path.indexOf('/manga/');
                          final relative = path.substring(index + 1);
                          localCoverFile = File('${appDir.path}/$relative');
                        } else {
                          localCoverFile = File(path);
                        }
                      } else {
                        localCoverFile = File('${appDir.path}/$path');
                      }
                    }

                    return ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: localCoverFile != null &&
                                localCoverFile.existsSync()
                            ? Image.file(
                                localCoverFile,
                                width: 50,
                                height: 75,
                                fit: BoxFit.cover,
                              )
                            : (manga.coverImageUrl != null
                                ? ExtendedImage.network(
                                    manga.coverImageUrl!,
                                    width: 50,
                                    height: 75,
                                    fit: BoxFit.cover,
                                    cache: true,
                                    loadStateChanged:
                                        (ExtendedImageState state) {
                                      switch (state.extendedImageLoadState) {
                                        case LoadState.loading:
                                          return const SizedBox(
                                              width: 50,
                                              height: 75,
                                              child: Center(
                                                  child:
                                                      CircularProgressIndicator(
                                                          strokeWidth: 2)));
                                        case LoadState.failed:
                                          return const SizedBox(
                                              width: 50,
                                              height: 75,
                                              child: Icon(Icons.broken_image));
                                        case LoadState.completed:
                                          return null;
                                      }
                                    },
                                  )
                                : const SizedBox(
                                    width: 50,
                                    height: 75,
                                    child: Icon(Icons.book))),
                      ),
                      title: Text(manga.title),
                      subtitle: Text(manga.author ?? ''),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          // Show delete confirmation dialog
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text(l10n.deleteConfirm),
                              content: Text(l10n.deleteConfirmMessage),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: Text(l10n.cancel),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: Colors.red,
                                  ),
                                  child: Text(l10n.delete),
                                ),
                              ],
                            ),
                          );
                          if (confirmed == true && context.mounted) {
                            await manager.deleteManga(manga.mangaId);
                            ref.invalidate(downloadedMangaProvider);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.deleteSuccess),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          }
                        },
                      ),
                      onTap: () {
                        context.push('/manga/${manga.mangaId}');
                      },
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => ErrorView(
                message: '${l10n.error}: $e',
                onRetry: () => ref.refresh(downloadedMangaProvider),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
