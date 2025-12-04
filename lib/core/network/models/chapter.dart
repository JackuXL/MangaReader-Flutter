import 'package:freezed_annotation/freezed_annotation.dart';

part 'chapter.freezed.dart';
part 'chapter.g.dart';

@freezed
class Chapter with _$Chapter {
  const factory Chapter({
    required int id,
    required int mangaId,
    required String title,
    required int chapterNumber,
    int? viewCount,
    List<String>? pageUrls,
    DateTime? createdAt,
  }) = _Chapter;

  factory Chapter.fromJson(Map<String, dynamic> json) => _$ChapterFromJson(json);
}








