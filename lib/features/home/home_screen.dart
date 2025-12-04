import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'providers/home_providers.dart';
import 'providers/announcement_provider.dart';
import 'providers/banner_provider.dart';
import 'presentation/widgets/manga_card.dart';
import 'presentation/widgets/announcement_dialog.dart';
import 'presentation/widgets/banner_carousel.dart';
import '../../core/network/models/manga.dart';
import '../../core/network/models/page.dart' as model;
import '../../l10n/app_localizations.dart';
import '../../core/widgets/error_view.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _hasShownAnnouncements = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndShowAnnouncements();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _checkAndShowAnnouncements() async {
    if (_hasShownAnnouncements) return;
    _hasShownAnnouncements = true;

    if (mounted) {
      await showAnnouncementDialogIfNeeded(context, ref);
    }
  }

  void _onSearch() {
    if (_searchController.text.isNotEmpty) {
      context.push('/search?q=${_searchController.text}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final popular = ref.watch(popularMangaProvider(page: 0));
    final newManga = ref.watch(newMangaProvider(page: 0));
    final recommended = ref.watch(recommendedMangaProvider(page: 0));

    // 1. Handle Errors (Unified)
    if (popular.hasError || newManga.hasError || recommended.hasError) {
      final error = popular.error ?? newManga.error ?? recommended.error;
      return Scaffold(
        appBar: _buildAppBar(context, l10n),
        body: Center(
          child: SmartErrorView(
            error: error!,
            onRetry: () {
              ref.invalidate(popularMangaProvider(page: 0));
              ref.invalidate(newMangaProvider(page: 0));
              ref.invalidate(recommendedMangaProvider(page: 0));
            },
          ),
        ),
      );
    }

    // 2. Handle Loading (Initial Unified Skeleton)
    final isInitialLoading =
        !popular.hasValue || !newManga.hasValue || !recommended.hasValue;
    if (isInitialLoading) {
      return Scaffold(
        appBar: _buildAppBar(context, l10n),
        body: _buildFullSkeleton(context),
      );
    }

    // 3. Show Content
    return Scaffold(
      appBar: _buildAppBar(context, l10n),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(bannersProvider);
          ref.invalidate(popularMangaProvider(page: 0));
          ref.invalidate(newMangaProvider(page: 0));
          ref.invalidate(recommendedMangaProvider(page: 0));
        },
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 8),
                child: BannerCarousel(),
              ),
            ),
            _buildSectionTitle(context, l10n.popularUpdates),
            _buildMangaList(popular.value!, l10n),
            _buildSectionTitle(context, l10n.newReleases),
            _buildMangaList(newManga.value!, l10n),
            _buildSectionTitle(context, l10n.recommended),
            _buildMangaList(recommended.value!, l10n),
            const SliverToBoxAdapter(child: SizedBox(height: 12)),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context, AppLocalizations l10n) {
    return AppBar(
      title: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(24),
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: l10n.searchHint,
            prefixIcon: const Icon(Icons.search),
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
            isDense: true,
          ),
          textAlignVertical: TextAlignVertical.center,
          onSubmitted: (value) => _onSearch(),
        ),
      ),
    );
  }

  Widget _buildFullSkeleton(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSkeletonSection(context),
          _buildSkeletonSection(context),
          _buildSkeletonSection(context),
        ],
      ),
    );
  }

  Widget _buildSkeletonSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Container(
            height: 24,
            width: 150,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        SizedBox(
          height: 220,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              return SizedBox(
                width: 120,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 170,
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 12,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            // TextButton(onPressed: () {}, child: const Text('See All')),
          ],
        ),
      ),
    );
  }

  Widget _buildMangaList(model.Page<Manga> page, AppLocalizations l10n) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 220,
        child: Builder(
          builder: (context) {
            final List<Manga> mangas = page.content;
            if (mangas.isEmpty) {
              return Center(child: Text(l10n.noMangaFound));
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              // Limit cache extent for horizontal list (only cache 1 screen width)
              cacheExtent: MediaQuery.of(context).size.width,
              itemCount: mangas.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 120,
                  child: MangaCard(manga: mangas[index]),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
