import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../home/presentation/widgets/manga_card.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/manga.dart';
import '../../../core/network/models/page.dart' as model;
import '../../../l10n/app_localizations.dart';

class TagMangaScreen extends ConsumerStatefulWidget {
  final String tag;

  const TagMangaScreen({super.key, required this.tag});

  @override
  ConsumerState<TagMangaScreen> createState() => _TagMangaScreenState();
}

class _TagMangaScreenState extends ConsumerState<TagMangaScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<Manga> _allManga = [];
  int _currentPage = 0;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  bool _isLoading = true;
  String? _error;
  String _sort = 'default';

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
      final response = await ref.read(apiClientProvider).getMangaByTag(
            widget.tag,
            page: 0,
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
      final response = await ref.read(apiClientProvider).getMangaByTag(
            widget.tag,
            page: nextPage,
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

  void _showSortOptions() {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(_sort == 'default' ? Icons.check : null),
              title: Text(l10n.defaultSort),
              onTap: () {
                Navigator.pop(context);
                if (_sort != 'default') {
                  setState(() => _sort = 'default');
                  _loadData();
                }
              },
            ),
            ListTile(
              leading: Icon(_sort == 'updated' ? Icons.check : null),
              title: Text(l10n.latestUpdate),
              onTap: () {
                Navigator.pop(context);
                if (_sort != 'updated') {
                  setState(() => _sort = 'updated');
                  _loadData();
                }
              },
            ),
            ListTile(
              leading: Icon(_sort == 'created' ? Icons.check : null),
              title: Text(l10n.newest),
              onTap: () {
                Navigator.pop(context);
                if (_sort != 'created') {
                  setState(() => _sort = 'created');
                  _loadData();
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.tag),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: _showSortOptions,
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

    return RefreshIndicator(
      onRefresh: _loadData,
      child: GridView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        cacheExtent: MediaQuery.of(context).size.height * 2,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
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
      ),
    );
  }
}

