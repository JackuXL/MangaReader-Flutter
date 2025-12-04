import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../home/presentation/widgets/manga_card.dart';
import '../providers/library_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/network/models/manga.dart';
import '../../../core/network/models/page.dart' as model;
import '../../../core/storage/grid_settings_provider.dart';
import '../../../core/widgets/error_view.dart';

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<Manga> _allManga = [];
  int _currentPage = 0;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    if (_isLoadingMore || !_hasMore || !_isInitialized) return;

    setState(() {
      _isLoadingMore = true;
    });

    try {
      final nextPage = _currentPage + 1;
      final page = await ref.read(userFavoritesProvider(page: nextPage).future);

      if (mounted) {
        setState(() {
          _allManga.addAll(page.content);
          _currentPage = nextPage;
          _hasMore = !page.last;
          _isLoadingMore = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingMore = false;
        });
      }
    }
  }

  void _initializeList(model.Page<Manga> firstPage) {
    setState(() {
      _allManga.clear();
      _allManga.addAll(firstPage.content);
      _currentPage = 0;
      _hasMore = !firstPage.last;
      _isInitialized = true;
    });
  }

  void _resetAndReload() {
    setState(() {
      _allManga.clear();
      _currentPage = 0;
      _hasMore = true;
      _isInitialized = false;
    });
    ref.invalidate(userFavoritesProvider(page: 0));
  }

  void _showFilterSheet() {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (context) => _FilterBottomSheet(
        l10n: l10n,
        onApply: _resetAndReload,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(libraryFilterProvider);
    final favoritesAsync = ref.watch(userFavoritesProvider(page: 0));

    // Listen to filter changes to reset the list
    ref.listen(libraryFilterProvider, (previous, next) {
      if (previous != next) {
        _resetAndReload();
      }
    });

    // Listen to first page data to initialize list
    ref.listen(userFavoritesProvider(page: 0), (previous, next) {
      next.whenData((page) {
        if (!_isInitialized || previous?.valueOrNull != next.valueOrNull) {
          _initializeList(page);
        }
      });
    });

    final hasActiveFilter =
        filter.tag != null || (filter.sort != null && filter.sort != 'default');

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.library),
        actions: [
          IconButton(
            icon: Badge(
              isLabelVisible: hasActiveFilter,
              child: const Icon(Icons.filter_list),
            ),
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      body: favoritesAsync.when(
        data: (firstPage) {
          if (!_isInitialized) {
            _initializeList(firstPage);
          }

          if (_allManga.isEmpty) {
            return Center(child: Text(l10n.noMangaFound));
          }

          final gridSettings = ref.watch(gridSettingsProvider);
          return RefreshIndicator(
            onRefresh: () async {
              _resetAndReload();
            },
            child: OrientationBuilder(
              builder: (context, orientation) {
                final columns = orientation == Orientation.portrait
                    ? gridSettings.portraitColumns
                    : gridSettings.landscapeColumns;
                return GridView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  cacheExtent: MediaQuery.of(context).size.height * 2,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount:
                      _allManga.length + (_isLoadingMore && _hasMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == _allManga.length) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    return MangaCard(manga: _allManga[index]);
                  },
                );
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => SmartErrorView(
          error: err,
          onRetry: () => _resetAndReload(),
        ),
      ),
    );
  }
}

class _FilterBottomSheet extends ConsumerStatefulWidget {
  final AppLocalizations l10n;
  final VoidCallback onApply;

  const _FilterBottomSheet({required this.l10n, required this.onApply});

  @override
  ConsumerState<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends ConsumerState<_FilterBottomSheet> {
  String? _selectedTag;
  String? _selectedSort;

  @override
  void initState() {
    super.initState();
    final filter = ref.read(libraryFilterProvider);
    _selectedTag = filter.tag;
    _selectedSort = filter.sort;
  }

  @override
  Widget build(BuildContext context) {
    final tagsAsync = ref.watch(mangaTagsProvider);
    final l10n = widget.l10n;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title row with close button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.filter,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Row(
                    children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _selectedTag = null;
                        _selectedSort = null;
                      });
                    },
                    child: Text(l10n.reset),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Sort section
              Text(
                l10n.sortBy,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildSortChip('default', l10n.defaultSort),
                  _buildSortChip('updated', l10n.latestUpdate),
                  _buildSortChip('created', l10n.newest),
                ],
              ),
              const SizedBox(height: 16),
              // Tags section
              Text(
                l10n.tags,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Expanded(
                child: tagsAsync.when(
                  data: (tags) {
                    if (tags.isEmpty) {
                      return Center(child: Text(l10n.noTagsFound));
                    }
                    return SingleChildScrollView(
                      controller: scrollController,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildTagChip(null, l10n.all),
                          ...tags.map((tag) => _buildTagChip(tag, tag)),
                        ],
                      ),
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, _) => Center(child: Text('Error: $err')),
                ),
              ),
              const SizedBox(height: 16),
              // Apply button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    ref
                        .read(libraryFilterProvider.notifier)
                        .setTag(_selectedTag);
                    ref
                        .read(libraryFilterProvider.notifier)
                        .setSort(_selectedSort);
                    Navigator.pop(context);
                  },
                  child: Text(l10n.confirm),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTagChip(String? tag, String label) {
    final isSelected = _selectedTag == tag;
    return FilterChip(
      selected: isSelected,
      label: Text(label),
      onSelected: (selected) {
        setState(() {
          _selectedTag = selected ? tag : null;
        });
      },
    );
  }

  Widget _buildSortChip(String sort, String label) {
    final isSelected =
        _selectedSort == sort || (sort == 'default' && _selectedSort == null);
    return ChoiceChip(
      selected: isSelected,
      label: Text(label),
      onSelected: (selected) {
        setState(() {
          _selectedSort = selected ? sort : 'default';
        });
      },
    );
  }
}
