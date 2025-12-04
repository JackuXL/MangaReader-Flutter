import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/manga.dart';
import '../../library/providers/library_provider.dart';
import 'widgets/manga_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/storage/grid_settings_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  final String query;

  const SearchScreen({super.key, required this.query});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<Manga> _allManga = [];
  int _currentPage = 0;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  bool _isLoading = true;
  String? _error;
  String _sort = 'default';
  String? _selectedTag;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadData();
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

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _error = null;
      _allManga.clear();
      _currentPage = 0;
      _hasMore = true;
    });

    try {
      final response = await ref.read(apiClientProvider).searchManga(
            widget.query,
            page: 0,
            tag: _selectedTag,
            sort: _sort,
          );
      if (response.success && response.data != null) {
        setState(() {
          _allManga.addAll(response.data!.content);
          _hasMore = !response.data!.last;
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = response.message;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_isLoadingMore || !_hasMore) return;

    setState(() {
      _isLoadingMore = true;
    });

    try {
      final nextPage = _currentPage + 1;
      final response = await ref.read(apiClientProvider).searchManga(
            widget.query,
            page: nextPage,
            tag: _selectedTag,
            sort: _sort,
          );

      if (mounted && response.success && response.data != null) {
        setState(() {
          _allManga.addAll(response.data!.content);
          _currentPage = nextPage;
          _hasMore = !response.data!.last;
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

  void _showFilterBottomSheet() {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (context) => _SearchFilterBottomSheet(
        l10n: l10n,
        initialSort: _sort,
        initialTag: _selectedTag,
        onApply: (sort, tag) {
          setState(() {
            _sort = sort;
            _selectedTag = tag;
          });
                        _loadData();
                      },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.searchHint}: ${widget.query}'),
        actions: [
          IconButton(
            icon: Badge(
              isLabelVisible: _selectedTag != null || _sort != 'default',
              child: const Icon(Icons.filter_list),
            ),
            onPressed: _showFilterBottomSheet,
          ),
        ],
      ),
      body: _buildBody(l10n),
    );
  }

  Widget _buildBody(AppLocalizations l10n) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_error!),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _loadData,
              child: Text(l10n.error),
            ),
          ],
        ),
      );
    }

    if (_allManga.isEmpty) {
      return Center(child: Text(l10n.noMangaFound));
    }

    final gridSettings = ref.watch(gridSettingsProvider);
    return RefreshIndicator(
      onRefresh: _loadData,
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
            itemCount: _allManga.length + (_isLoadingMore && _hasMore ? 1 : 0),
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
}
}

class _SearchFilterBottomSheet extends ConsumerStatefulWidget {
  final AppLocalizations l10n;
  final String initialSort;
  final String? initialTag;
  final void Function(String sort, String? tag) onApply;

  const _SearchFilterBottomSheet({
    required this.l10n,
    required this.initialSort,
    required this.initialTag,
    required this.onApply,
  });

  @override
  ConsumerState<_SearchFilterBottomSheet> createState() =>
      _SearchFilterBottomSheetState();
}

class _SearchFilterBottomSheetState
    extends ConsumerState<_SearchFilterBottomSheet> {
  late String _sort;
  late String? _selectedTag;

  @override
  void initState() {
    super.initState();
    _sort = widget.initialSort;
    _selectedTag = widget.initialTag;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    final tagsAsync = ref.watch(mangaTagsProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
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
                            _sort = 'default';
                            _selectedTag = null;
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
                  ChoiceChip(
                    selected: _sort == 'default',
                    label: Text(l10n.defaultSort),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _sort = 'default');
                      }
                    },
                  ),
                  ChoiceChip(
                    selected: _sort == 'updated',
                    label: Text(l10n.latestUpdate),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _sort = 'updated');
                      }
                    },
                  ),
                  ChoiceChip(
                    selected: _sort == 'created',
                    label: Text(l10n.newest),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _sort = 'created');
                      }
                    },
                  ),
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
                          ChoiceChip(
                            selected: _selectedTag == null,
                            label: Text(l10n.all),
                            onSelected: (selected) {
                              if (selected) {
                                setState(() => _selectedTag = null);
                              }
                            },
                          ),
                          ...tags.map((tag) => ChoiceChip(
                                selected: _selectedTag == tag,
                                label: Text(tag),
                                onSelected: (selected) {
                                  setState(() =>
                                      _selectedTag = selected ? tag : null);
                                },
                              )),
                        ],
                      ),
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, _) => Center(child: Text(l10n.noTagsFound)),
                ),
              ),
              const SizedBox(height: 16),
              // Apply button
              SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pop(context);
                      widget.onApply(_sort, _selectedTag);
                    },
                    child: Text(l10n.confirm),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
