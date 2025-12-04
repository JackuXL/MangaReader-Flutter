import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/network/models/announcement.dart';
import '../../../../l10n/app_localizations.dart';
import '../../providers/announcement_provider.dart';

class AnnouncementDialog extends ConsumerWidget {
  final List<Announcement> announcements;

  const AnnouncementDialog({super.key, required this.announcements});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final dismissedAsync = ref.watch(dismissedAnnouncementsProvider);
    final dismissed = dismissedAsync.valueOrNull ?? {};

    // Filter out dismissed announcements
    final visibleAnnouncements = announcements
        .where((a) => !dismissed.contains(getAnnouncementKey(a)))
        .toList();

    if (visibleAnnouncements.isEmpty) {
      return const SizedBox.shrink();
    }

    return AlertDialog(
      title: Row(
        children: [
          Icon(
            Icons.campaign,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Text(l10n.announcement),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: visibleAnnouncements.length,
          separatorBuilder: (context, index) => const Divider(),
          itemBuilder: (context, index) {
            final announcement = visibleAnnouncements[index];
            return _AnnouncementItem(announcement: announcement);
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            // Dismiss all visible announcements
            for (final announcement in visibleAnnouncements) {
              ref
                  .read(dismissedAnnouncementsProvider.notifier)
                  .dismiss(getAnnouncementKey(announcement));
            }
            Navigator.of(context).pop();
          },
          child: Text(l10n.dontShowAgain),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.confirm),
        ),
      ],
    );
  }
}

class _AnnouncementItem extends StatelessWidget {
  final Announcement announcement;

  const _AnnouncementItem({required this.announcement});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: announcement.link != null
          ? () {
              Navigator.of(context).pop();
              context.push(announcement.link!);
            }
          : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildTypeIcon(context, announcement.type),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    announcement.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                if (announcement.link != null)
                  Icon(
                    Icons.chevron_right,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.only(left: 32),
              child: Text(
                announcement.content,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeIcon(BuildContext context, String type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'warning':
        icon = Icons.warning_amber;
        color = Colors.orange;
        break;
      case 'error':
        icon = Icons.error;
        color = Colors.red;
        break;
      case 'success':
        icon = Icons.check_circle;
        color = Colors.green;
        break;
      case 'info':
      default:
        icon = Icons.info;
        color = Theme.of(context).colorScheme.primary;
        break;
    }

    return Icon(icon, color: color, size: 20);
  }
}

/// Shows the announcement dialog if there are any announcements to show
Future<void> showAnnouncementDialogIfNeeded(
    BuildContext context, WidgetRef ref) async {
  try {
    // Wait for both providers to load
    final announcements = await ref.read(announcementsProvider.future);
    final dismissed = await ref.read(dismissedAnnouncementsProvider.future);

    // Filter out dismissed announcements
    final visibleAnnouncements = announcements
        .where((a) => !dismissed.contains(getAnnouncementKey(a)))
        .toList();

    if (visibleAnnouncements.isNotEmpty && context.mounted) {
      showDialog(
        context: context,
        builder: (dialogContext) =>
            AnnouncementDialog(announcements: visibleAnnouncements),
      );
    }
  } catch (e) {
    // Silently fail if announcements can't be loaded
  }
}
