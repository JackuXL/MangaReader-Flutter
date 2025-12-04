import 'package:freezed_annotation/freezed_annotation.dart';

part 'banner.freezed.dart';
part 'banner.g.dart';

@freezed
class BannerItem with _$BannerItem {
  const factory BannerItem({
    required String imageUrl,
    required String title,
    String? link,
    int? mangaId,
    @Default(0) int sortOrder,
    @Default(true) bool enabled,
  }) = _BannerItem;

  factory BannerItem.fromJson(Map<String, dynamic> json) =>
      _$BannerItemFromJson(json);
}

