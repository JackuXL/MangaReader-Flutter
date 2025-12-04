import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/api_client.dart';

part 'avatar_provider.g.dart';

// Provider for fetching avatar URLs from API
@riverpod
Future<List<String>> avatarUrls(AvatarUrlsRef ref) async {
  try {
    final response = await ref.read(apiClientProvider).getAvatars();
    if (response.success && response.data != null) {
      return response.data!.urls;
    }
    return [];
  } catch (e) {
    return [];
  }
}

@Riverpod(keepAlive: true)
class AvatarController extends _$AvatarController {
  static const _storageKey = 'user_avatar_url';

  @override
  Future<String?> build() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_storageKey);
  }

  Future<void> setAvatar(String? avatarUrl) async {
    final prefs = await SharedPreferences.getInstance();
    if (avatarUrl == null) {
      await prefs.remove(_storageKey);
    } else {
      await prefs.setString(_storageKey, avatarUrl);
    }
    state = AsyncValue.data(avatarUrl);
  }
}
