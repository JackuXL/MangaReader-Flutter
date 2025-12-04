import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/banner.dart';

part 'banner_provider.g.dart';

@riverpod
Future<List<BannerItem>> banners(BannersRef ref) async {
  try {
    final response = await ref.watch(apiClientProvider).getBanners();
    if (response.success && response.data != null) {
      // Filter enabled banners and sort by sortOrder
      final banners = response.data!
          .where((b) => b.enabled)
          .toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      return banners;
    }
    return [];
  } catch (e) {
    return [];
  }
}

