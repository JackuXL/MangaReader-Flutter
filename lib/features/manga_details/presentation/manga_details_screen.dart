import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:isar/isar.dart';
import '../../../../core/storage/entities/chapter_entity.dart';
import '../../download/download_manager.dart';
import '../../../../core/network/models/manga.dart';
import '../../../../core/network/models/chapter.dart';
import '../providers/manga_details_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../../core/storage/entities/manga_entity.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/utils/auth_utils.dart';

final localMangaProvider =
    FutureProvider.family<MangaEntity?, int>((ref, mangaId) async {
  final isar = await ref.watch(isarProvider);
  return isar.mangaEntitys.filter().mangaIdEqualTo(mangaId).findFirst();
});

final localMangaStreamProvider =
    StreamProvider.family<MangaEntity?, int>((ref, mangaId) async* {
  final isar = await ref.watch(isarProvider);
  final query = isar.mangaEntitys.filter().mangaIdEqualTo(mangaId).build();
  await for (final result in query.watch(fireImmediately: true)) {
    yield result.firstOrNull;
  }
});

final localChaptersStreamProvider =
    StreamProvider.family<List<int>, int>((ref, mangaId) async* {
  final isar = await ref.watch(isarProvider);
  final query = isar.chapterEntitys
      .filter()
      .mangaIdEqualTo(mangaId)
      .isDownloadedEqualTo(true)
      .build();
  await for (final result in query.watch(fireImmediately: true)) {
    yield result.map((e) => e.chapterId).toList();
  }
});

class MangaDetailsScreen extends ConsumerStatefulWidget {
  final int mangaId;

  const MangaDetailsScreen({super.key, required this.mangaId});

  @override
  ConsumerState<MangaDetailsScreen> createState() => _MangaDetailsScreenState();
}

enum SelectionMode { none, download, delete }

class _MangaDetailsScreenState extends ConsumerState<MangaDetailsScreen> {
  SelectionMode _selectionMode = SelectionMode.none;
  final Set<int> _selectedChapterIds = {};
  bool _isChapterAscending = true; // true = ascending (oldest first), false = descending (newest first)

  bool get _isSelectionMode => _selectionMode != SelectionMode.none;

  void _toggleSelectionMode([SelectionMode? mode]) {
    setState(() {
      if (mode != null && _selectionMode != mode) {
        _selectionMode = mode;
        _selectedChapterIds.clear();
      } else {
        _selectionMode = SelectionMode.none;
        _selectedChapterIds.clear();
      }
    });
  }

  void _toggleChapterSelection(int chapterId) {
    setState(() {
      if (_selectedChapterIds.contains(chapterId)) {
        _selectedChapterIds.remove(chapterId);
      } else {
        _selectedChapterIds.add(chapterId);
      }
    });
  }

  void _selectAll(List<Chapter> chapters, List<int> downloadedIds) {
    setState(() {
      _selectedChapterIds.clear();
      for (final chapter in chapters) {
        if (_selectionMode == SelectionMode.download) {
          // Select all chapters that are not downloaded
          if (!downloadedIds.contains(chapter.id)) {
            _selectedChapterIds.add(chapter.id);
          }
        } else if (_selectionMode == SelectionMode.delete) {
          // Select all chapters that are downloaded
          if (downloadedIds.contains(chapter.id)) {
            _selectedChapterIds.add(chapter.id);
          }
        }
      }
    });
  }

  void _deselectAll() {
    setState(() {
      _selectedChapterIds.clear();
    });
  }

  void _downloadSelected(WidgetRef ref, AppLocalizations l10n,
      List<Chapter> chapters, String mangaTitle) {
    for (final chapterId in _selectedChapterIds) {
      final chapter = chapters.where((c) => c.id == chapterId).firstOrNull;
      ref.read(downloadManagerProvider.notifier).downloadChapter(
            widget.mangaId,
            chapterId,
            chapterTitle: chapter?.title,
            mangaTitle: mangaTitle,
          );
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('${l10n.addedToDownloadList} (${_selectedChapterIds.length})'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    _toggleSelectionMode();
  }

  Future<void> _deleteSelected(WidgetRef ref, AppLocalizations l10n) async {
    final count = _selectedChapterIds.length;
    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteConfirm),
        content: Text('${l10n.deleteConfirmMessage} ($count)'),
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

    if (confirmed == true) {
      for (final chapterId in _selectedChapterIds) {
        await ref
            .read(downloadManagerProvider.notifier)
            .deleteChapter(chapterId);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.deleteSuccess} ($count)'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        _toggleSelectionMode();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final mangaAsync = ref.watch(mangaDetailsProvider(widget.mangaId));
    final chaptersAsync = ref.watch(mangaChaptersProvider(widget.mangaId));
    final isFavoriteAsync = ref.watch(favoriteStatusProvider(widget.mangaId));
    final localMangaAsync = ref.watch(localMangaStreamProvider(widget.mangaId));
    final downloadedChapterIdsAsync =
        ref.watch(localChaptersStreamProvider(widget.mangaId));
    final downloadedChapterIds = downloadedChapterIdsAsync.valueOrNull ?? [];

    return Scaffold(
      bottomNavigationBar: _isSelectionMode
          ? SafeArea(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    TextButton(
                      onPressed: _toggleSelectionMode,
                      child: Text(l10n.cancelSelection),
                    ),
                    const Spacer(),
                    if (_selectionMode == SelectionMode.download)
                      FilledButton.icon(
                        onPressed: _selectedChapterIds.isEmpty
                            ? null
                            : () {
                                final chapters =
                                    chaptersAsync.valueOrNull ?? [];
                                final mangaTitle =
                                    mangaAsync.valueOrNull?.title ?? '';
                                _downloadSelected(
                                    ref, l10n, chapters, mangaTitle);
                              },
                        icon: const Icon(Icons.download),
                        label: Text(
                            '${l10n.downloadSelected} (${_selectedChapterIds.length})'),
                      )
                    else if (_selectionMode == SelectionMode.delete)
                      FilledButton.icon(
                        onPressed: _selectedChapterIds.isEmpty
                            ? null
                            : () => _deleteSelected(ref, l10n),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        icon: const Icon(Icons.delete),
                        label: Text(
                            '${l10n.deleteSelected} (${_selectedChapterIds.length})'),
                      ),
                  ],
                ),
              ),
            )
          : null,
      body: mangaAsync.when(
        data: (manga) => CustomScrollView(
          slivers: [
            _buildSliverAppBar(context, manga, ref, isFavoriteAsync),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      manga.title,
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          manga.author ?? 'Unknown Author',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.secondary),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: manga.isFinish == '1'
                                ? Colors.green.withValues(alpha: 0.1)
                                : Colors.blue.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                manga.isFinish == '1'
                                    ? Icons.check_circle
                                    : Icons.schedule,
                                size: 14,
                                color: manga.isFinish == '1'
                                    ? Colors.green
                                    : Colors.blue,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                manga.isFinish == '1'
                                    ? l10n.completed
                                    : l10n.ongoing,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: manga.isFinish == '1'
                                      ? Colors.green[700]
                                      : Colors.blue[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (manga.onlineTime != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.update,
                            size: 14,
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${l10n.updatedAt}${DateFormat('yyyy-MM-dd').format(manga.onlineTime!)}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (manga.tags != null && manga.tags!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: manga.tags!
                            .map((tag) => InkWell(
                                  onTap: () => context.push('/tag/$tag'),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .surfaceContainerHighest
                                          .withValues(alpha: 0.5),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .outlineVariant
                                            .withValues(alpha: 0.5),
                                      ),
                                    ),
                                    child: Text(
                                      tag,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Text(
                      manga.description ?? l10n.noDescription,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    _buildActionButtons(
                        context, chaptersAsync, localMangaAsync, l10n),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              l10n.chapters,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 8),
                            // Sort toggle button
                            InkWell(
                              onTap: () {
                                setState(() {
                                  _isChapterAscending = !_isChapterAscending;
                                });
                              },
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _isChapterAscending
                                          ? Icons.arrow_upward
                                          : Icons.arrow_downward,
                                      size: 14,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      _isChapterAscending
                                          ? l10n.ascending
                                          : l10n.descending,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (_isSelectionMode)
                          Row(
                            children: [
                              Text(
                                  '${l10n.selectedCount}${_selectedChapterIds.length}'),
                              const SizedBox(width: 8),
                              TextButton(
                                onPressed: () {
                                  final chapters =
                                      chaptersAsync.valueOrNull ?? [];
                                  final targetCount = _selectionMode ==
                                          SelectionMode.download
                                      ? chapters
                                          .where((c) => !downloadedChapterIds
                                              .contains(c.id))
                                          .length
                                      : chapters
                                          .where((c) => downloadedChapterIds
                                              .contains(c.id))
                                          .length;
                                  if (_selectedChapterIds.length ==
                                      targetCount) {
                                    _deselectAll();
                                  } else {
                                    _selectAll(chapters, downloadedChapterIds);
                                  }
                                },
                                child: Builder(
                                  builder: (context) {
                                    final chapters =
                                        chaptersAsync.valueOrNull ?? [];
                                    final targetCount = _selectionMode ==
                                            SelectionMode.download
                                        ? chapters
                                            .where((c) => !downloadedChapterIds
                                                .contains(c.id))
                                            .length
                                        : chapters
                                            .where((c) => downloadedChapterIds
                                                .contains(c.id))
                                            .length;
                                    return Text(
                                      _selectedChapterIds.length == targetCount
                                          ? l10n.deselectAll
                                          : l10n.selectAll,
                                    );
                                  },
                                ),
                              ),
                            ],
                          )
                        else
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextButton.icon(
                                onPressed: () => _toggleSelectionMode(
                                    SelectionMode.download),
                                icon: const Icon(Icons.download_for_offline,
                                    size: 18),
                                label: Text(l10n.batchDownload),
                              ),
                              if (downloadedChapterIds.isNotEmpty)
                                TextButton.icon(
                                  onPressed: () => _toggleSelectionMode(
                                      SelectionMode.delete),
                                  icon: const Icon(Icons.delete_sweep,
                                      size: 18, color: Colors.red),
                                  label: Text(l10n.batchDelete,
                                      style:
                                          const TextStyle(color: Colors.red)),
                                ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            chaptersAsync.when(
              data: (chapters) {
                // Sort chapters based on current sort order
                final sortedChapters = _isChapterAscending
                    ? chapters
                    : chapters.reversed.toList();
                return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final chapter = sortedChapters[index];
                    final isLastRead =
                        localMangaAsync.valueOrNull?.lastReadChapterId ==
                            chapter.id;
                    final isDownloaded =
                        downloadedChapterIds.contains(chapter.id);
                    final isSelected = _selectedChapterIds.contains(chapter.id);

                    return ListTile(
                      textColor: Theme.of(context).colorScheme.onSurface,
                      selectedTileColor:
                          Theme.of(context).colorScheme.primaryContainer,
                      selected: isLastRead,
                      leading: _isSelectionMode
                          ? Checkbox(
                              value: isSelected,
                              onChanged: (_selectionMode ==
                                              SelectionMode.download &&
                                          isDownloaded) ||
                                      (_selectionMode == SelectionMode.delete &&
                                          !isDownloaded)
                                  ? null
                                  : (value) =>
                                      _toggleChapterSelection(chapter.id),
                            )
                          : null,
                      title: Text(
                        chapter.title,
                        style: TextStyle(
                          fontWeight:
                              isLastRead ? FontWeight.bold : FontWeight.normal,
                          color: (_selectionMode == SelectionMode.download &&
                                      isDownloaded) ||
                                  (_selectionMode == SelectionMode.delete &&
                                      !isDownloaded)
                              ? Theme.of(context).colorScheme.onSurfaceVariant
                              : isLastRead
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                '${l10n.chapter} ${chapter.chapterNumber}',
                                style: TextStyle(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                              ),
                              if (isDownloaded) ...[
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.download_done,
                                  size: 14,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ],
                            ],
                          ),
                          if (isLastRead &&
                              localMangaAsync.value?.lastReadPageIndex != null)
                            Text(
                              '${l10n.lastReadPage}${localMangaAsync.value!.lastReadPageIndex! + 1}${l10n.pageSuffix}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                        ],
                      ),
                      trailing: _isSelectionMode
                          ? null
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: Icon(isDownloaded
                                      ? Icons.delete
                                      : Icons.download),
                                  color: isDownloaded ? Colors.red : null,
                                  onPressed: () async {
                                    if (isDownloaded) {
                                      // Show delete confirmation dialog
                                      final confirmed = await showDialog<bool>(
                                        context: context,
                                        builder: (ctx) => AlertDialog(
                                          title: Text(l10n.deleteConfirm),
                                          content:
                                              Text(l10n.deleteConfirmMessage),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(ctx, false),
                                              child: Text(l10n.cancel),
                                            ),
                                            FilledButton(
                                              onPressed: () =>
                                                  Navigator.pop(ctx, true),
                                              style: FilledButton.styleFrom(
                                                backgroundColor: Colors.red,
                                              ),
                                              child: Text(l10n.delete),
                                            ),
                                          ],
                                        ),
                                      );
                                      if (confirmed == true &&
                                          context.mounted) {
                                        await ref
                                            .read(downloadManagerProvider
                                                .notifier)
                                            .deleteChapter(chapter.id);
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(l10n.deleteSuccess),
                                              behavior:
                                                  SnackBarBehavior.floating,
                                            ),
                                          );
                                        }
                                      }
                                    } else {
                                      ref
                                          .read(
                                              downloadManagerProvider.notifier)
                                          .downloadChapter(
                                            widget.mangaId,
                                            chapter.id,
                                            chapterTitle: chapter.title,
                                            mangaTitle: manga.title,
                                          );
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content:
                                              Text(l10n.addedToDownloadList),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    }
                                  },
                                ),
                                const Icon(Icons.chevron_right),
                              ],
                            ),
                      onTap: () {
                        if (_isSelectionMode) {
                          // In download mode, only allow selecting non-downloaded chapters
                          // In delete mode, only allow selecting downloaded chapters
                          final canSelect =
                              (_selectionMode == SelectionMode.download &&
                                      !isDownloaded) ||
                                  (_selectionMode == SelectionMode.delete &&
                                      isDownloaded);
                          if (canSelect) {
                            _toggleChapterSelection(chapter.id);
                          }
                        } else {
                          context.push('/read/${widget.mangaId}/${chapter.id}');
                        }
                      },
                    );
                  },
                  childCount: sortedChapters.length,
                ),
              );
              },
              loading: () => const SliverToBoxAdapter(
                  child: Center(child: CircularProgressIndicator())),
              error: (e, _) => SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ErrorView(
                    message: e.toString(),
                    onRetry: () =>
                        ref.refresh(mangaChaptersProvider(widget.mangaId)),
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => SmartErrorView(
          error: e,
          onRetry: () => ref.refresh(mangaDetailsProvider(widget.mangaId)),
        ),
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, Manga manga, WidgetRef ref,
      AsyncValue<bool> isFavoriteAsync) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            ExtendedImage.network(
              manga.coverImageUrl ?? '',
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: isFavoriteAsync.when(
            data: (isFav) => Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.red : Colors.white),
            loading: () => const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: Colors.white)),
            error: (_, __) =>
                const Icon(Icons.favorite_border, color: Colors.white),
          ),
          onPressed: () async {
            final l10n = AppLocalizations.of(context);
            // Check if user is authenticated
            final isAuthenticated = await checkAuthAndShowDialog(context, ref);
            if (!isAuthenticated || !context.mounted) return;

            final result = await ref
                .read(favoriteStatusProvider(widget.mangaId).notifier)
                .toggle();
            if (result != null && context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(result
                      ? l10n.addedToFavorites
                      : l10n.removedFromFavorites),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons(
      BuildContext context,
      AsyncValue<List<Chapter>> chaptersAsync,
      AsyncValue<MangaEntity?> localMangaAsync,
      AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: () {
              chaptersAsync.whenData((chapters) {
                if (chapters.isNotEmpty) {
                  int targetChapterId = chapters.first
                      .id; // Default to first in list (usually latest if desc, or first if asc)

                  // Check logic:
                  bool isDescending = false;
                  if (chapters.length > 1) {
                    isDescending = chapters.first.chapterNumber >
                        chapters.last.chapterNumber;
                  }

                  if (localMangaAsync.value != null &&
                      localMangaAsync.value!.lastReadChapterId != null) {
                    // Continue Reading
                    targetChapterId = localMangaAsync.value!.lastReadChapterId!;
                  } else {
                    // Start Reading
                    if (isDescending) {
                      targetChapterId = chapters.last.id;
                    } else {
                      targetChapterId = chapters.first.id;
                    }
                  }

                  context.push('/read/${widget.mangaId}/$targetChapterId');
                }
              });
            },
            icon: const Icon(Icons.book),
            label: Text((localMangaAsync.value?.lastReadChapterId != null)
                ? l10n.continueReading
                : l10n.startReading),
          ),
        ),
      ],
    );
  }
}
