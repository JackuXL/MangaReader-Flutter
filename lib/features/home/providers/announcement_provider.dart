import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/announcement.dart';

part 'announcement_provider.g.dart';

const _dismissedAnnouncementsKey = 'dismissed_announcements';

@riverpod
Future<List<Announcement>> announcements(AnnouncementsRef ref) async {
  try {
    final response = await ref.watch(apiClientProvider).getAnnouncements();
    if (response.success && response.data != null) {
      // Sort by sortOrder
      final announcements = response.data!.toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      return announcements;
    }
    return [];
  } catch (e) {
    return [];
  }
}

@riverpod
class DismissedAnnouncements extends _$DismissedAnnouncements {
  @override
  Future<Set<String>> build() async {
    final prefs = await SharedPreferences.getInstance();
    final dismissed = prefs.getStringList(_dismissedAnnouncementsKey) ?? [];
    return dismissed.toSet();
  }

  Future<void> dismiss(String announcementKey) async {
    final current = state.valueOrNull ?? {};
    final updated = {...current, announcementKey};
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_dismissedAnnouncementsKey, updated.toList());
    
    state = AsyncValue.data(updated);
  }

  bool isDismissed(String announcementKey) {
    return state.valueOrNull?.contains(announcementKey) ?? false;
  }
}

/// Generate a unique key for an announcement based on its content
String getAnnouncementKey(Announcement announcement) {
  return '${announcement.title}_${announcement.content.hashCode}';
}

