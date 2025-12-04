import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../home/presentation/widgets/manga_card.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/favorites_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/utils/auth_utils.dart';
import '../../../core/storage/grid_settings_provider.dart';

class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isSelectionMode = false;
  final Set<int> _selectedIds = {};

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Only invalidate favorites if user is authenticated
      final authState = ref.read(authControllerProvider);
      if (authState.valueOrNull != null) {
        ref.invalidate(favoritesNotifierProvider);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(favoritesNotifierProvider.notifier).loadMore();
    }
  }

  void _toggleSelection(int id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
        if (_selectedIds.isEmpty) {
          _isSelectionMode = false;
        }
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _enterSelectionMode(int id) {
    setState(() {
      _isSelectionMode = true;
      _selectedIds.add(id);
    });
  }

  void _exitSelectionMode() {
    setState(() {
      _isSelectionMode = false;
      _selectedIds.clear();
    });
  }

  Future<void> _deleteSelected() async {
    if (_selectedIds.isEmpty) return;
    final ids = Set<int>.from(_selectedIds); // copy

    // Optimistic update or waiting?
    // Let's show loading dialog or something
    // Or just wait
    await ref.read(favoritesNotifierProvider.notifier).deleteSelected(ids);
    _exitSelectionMode();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final authState = ref.watch(authControllerProvider);
    final isAuthenticated = authState.valueOrNull != null;

    // If not authenticated, show login prompt
    if (!isAuthenticated) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.favorites)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.favorite_border,
                size: 64,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.loginRequiredMessage,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => checkAuthAndShowDialog(context, ref),
                child: Text(l10n.login),
              ),
            ],
          ),
        ),
      );
    }

    final favoritesAsync = ref.watch(favoritesNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        leading: _isSelectionMode
            ? IconButton(
                icon: const Icon(Icons.close), onPressed: _exitSelectionMode)
            : null,
        title: Text(_isSelectionMode
            ? '${_selectedIds.length} selected'
            : l10n.favorites),
        actions: [
          if (_isSelectionMode)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: _deleteSelected,
            ),
        ],
      ),
      body: favoritesAsync.when(
        skipLoadingOnRefresh: true,
        data: (mangas) {
          if (mangas.isEmpty) {
            return RefreshIndicator(
              onRefresh: () async =>
                  ref.refresh(favoritesNotifierProvider.future),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7,
                    child: Center(child: Text(l10n.noMangaFound)),
                  ),
                ],
              ),
            );
          }
          final gridSettings = ref.watch(gridSettingsProvider);
          return RefreshIndicator(
            onRefresh: () async =>
                ref.refresh(favoritesNotifierProvider.future),
            child: OrientationBuilder(
              builder: (context, orientation) {
                final columns = orientation == Orientation.portrait
                    ? gridSettings.portraitColumns
                    : gridSettings.landscapeColumns;
                return GridView.builder(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  cacheExtent: MediaQuery.of(context).size.height * 2,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: mangas.length,
                  itemBuilder: (context, index) {
                    final manga = mangas[index];
                    final isSelected = _selectedIds.contains(manga.id);

                    return Stack(
                      children: [
                        GestureDetector(
                          onLongPress: () => _enterSelectionMode(manga.id),
                          onTap: () {
                            if (_isSelectionMode) {
                              _toggleSelection(manga.id);
                            } else {
                              context.push('/manga/${manga.id}');
                            }
                          },
                          child: MangaCard(manga: manga),
                        ),
                        if (_isSelectionMode)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                              child: Icon(
                                isSelected
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                color: isSelected
                                    ? Theme.of(context).primaryColor
                                    : Colors.grey,
                              ),
                            ),
                          ),
                        if (_isSelectionMode && isSelected)
                          Positioned.fill(
                            child: Container(
                              color: Theme.of(context)
                                  .primaryColor
                                  .withValues(alpha: 0.2),
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            ),
          );
        },
        loading: () => _buildSkeletonGrid(context),
        error: (err, stack) => RefreshIndicator(
          onRefresh: () async => ref.refresh(favoritesNotifierProvider.future),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: MediaQuery.of(context).size.height -
                  AppBar().preferredSize.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom -
                  100,
              child: SmartErrorView(
                error: err,
                onRetry: () => ref.refresh(favoritesNotifierProvider),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonGrid(BuildContext context) {
    final gridSettings = ref.watch(gridSettingsProvider);
    return OrientationBuilder(
      builder: (context, orientation) {
        final columns = orientation == Orientation.portrait
            ? gridSettings.portraitColumns
            : gridSettings.landscapeColumns;
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            childAspectRatio: 0.7,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: columns * 3,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
            );
          },
        );
      },
    );
  }
}
