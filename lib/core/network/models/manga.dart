import 'package:freezed_annotation/freezed_annotation.dart';

part 'manga.freezed.dart';
part 'manga.g.dart';

@freezed
class Manga with _$Manga {
  const factory Manga({
    required int id,
    required String title,
    String? oldName,
    String? description,
    String? coverImageUrl,
    List<String>? detailImages,
    String? author,
    String? slogan,
    bool? isChoiceness,
    bool? isRecommend,
    bool? isNew,
    String? period,
    bool? isPutaway,
    DateTime? putawayTime,
    DateTime? onlineTime,
    String? tendency,
    String? country,
    String? isFinish, // Kept as String per OpenAPI, likely "0"/"1" or enum
    int? sortOrder,
    int? viewCount,
    int? favoriteCount,
    int? chapterCount,
    List<String>? tags,
    List<String>? labels,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Manga;

  factory Manga.fromJson(Map<String, dynamic> json) => _$MangaFromJson(json);
}

