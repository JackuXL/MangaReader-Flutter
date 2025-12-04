import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/network/models/manga.dart';
import '../../../../l10n/app_localizations.dart';

class MangaCard extends StatelessWidget {
  final Manga manga;

  const MangaCard({super.key, required this.manga});

  String? _formatUpdateTime(AppLocalizations l10n) {
    final updateTime = manga.onlineTime ?? manga.updatedAt;
    if (updateTime == null) return null;

    final now = DateTime.now();
    final diff = now.difference(updateTime);

    if (diff.inDays == 0) {
      if (diff.inHours == 0) {
        return '${diff.inMinutes}${l10n.minutesAgo}';
      }
      return '${diff.inHours}${l10n.hoursAgo}';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}${l10n.daysAgo}';
    } else if (diff.inDays < 30) {
      return '${(diff.inDays / 7).floor()}${l10n.weeksAgo}';
    } else if (diff.inDays < 365) {
      return DateFormat('MM-dd').format(updateTime);
    } else {
      return DateFormat('yy-MM').format(updateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final updateTimeStr = _formatUpdateTime(l10n);

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: () => context.push('/manga/${manga.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox.expand(
                child: (manga.coverImageUrl != null &&
                        manga.coverImageUrl!.isNotEmpty)
                    ? ExtendedImage.network(
                        manga.coverImageUrl!,
                        fit: BoxFit.cover,
                        cache: true,
                        cacheWidth: 300, // Limit cache size for faster loading
                        //enableMemoryCache: true,
                        loadStateChanged: (ExtendedImageState state) {
                          switch (state.extendedImageLoadState) {
                            case LoadState.loading:
                              return Container(color: Colors.grey[300]);
                            case LoadState.failed:
                              return const Center(
                                  child: Icon(Icons.broken_image,
                                      color: Colors.grey));
                            case LoadState.completed:
                              return null; // Use default rendering
                          }
                        },
                      )
                    : const Center(
                        child: Icon(Icons.book, size: 40, color: Colors.grey)),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    manga.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  if (updateTimeStr != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      updateTimeStr,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                            fontSize: 11,
                          ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
