// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chapter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChapterImpl _$$ChapterImplFromJson(Map<String, dynamic> json) =>
    _$ChapterImpl(
      id: (json['id'] as num).toInt(),
      mangaId: (json['mangaId'] as num).toInt(),
      title: json['title'] as String,
      chapterNumber: (json['chapterNumber'] as num).toInt(),
      viewCount: (json['viewCount'] as num?)?.toInt(),
      pageUrls: (json['pageUrls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ChapterImplToJson(_$ChapterImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mangaId': instance.mangaId,
      'title': instance.title,
      'chapterNumber': instance.chapterNumber,
      'viewCount': instance.viewCount,
      'pageUrls': instance.pageUrls,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
