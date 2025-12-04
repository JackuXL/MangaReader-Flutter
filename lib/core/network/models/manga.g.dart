// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manga.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MangaImpl _$$MangaImplFromJson(Map<String, dynamic> json) => _$MangaImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      oldName: json['oldName'] as String?,
      description: json['description'] as String?,
      coverImageUrl: json['coverImageUrl'] as String?,
      detailImages: (json['detailImages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      author: json['author'] as String?,
      slogan: json['slogan'] as String?,
      isChoiceness: json['isChoiceness'] as bool?,
      isRecommend: json['isRecommend'] as bool?,
      isNew: json['isNew'] as bool?,
      period: json['period'] as String?,
      isPutaway: json['isPutaway'] as bool?,
      putawayTime: json['putawayTime'] == null
          ? null
          : DateTime.parse(json['putawayTime'] as String),
      onlineTime: json['onlineTime'] == null
          ? null
          : DateTime.parse(json['onlineTime'] as String),
      tendency: json['tendency'] as String?,
      country: json['country'] as String?,
      isFinish: json['isFinish'] as String?,
      sortOrder: (json['sortOrder'] as num?)?.toInt(),
      viewCount: (json['viewCount'] as num?)?.toInt(),
      favoriteCount: (json['favoriteCount'] as num?)?.toInt(),
      chapterCount: (json['chapterCount'] as num?)?.toInt(),
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      labels:
          (json['labels'] as List<dynamic>?)?.map((e) => e as String).toList(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$MangaImplToJson(_$MangaImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'oldName': instance.oldName,
      'description': instance.description,
      'coverImageUrl': instance.coverImageUrl,
      'detailImages': instance.detailImages,
      'author': instance.author,
      'slogan': instance.slogan,
      'isChoiceness': instance.isChoiceness,
      'isRecommend': instance.isRecommend,
      'isNew': instance.isNew,
      'period': instance.period,
      'isPutaway': instance.isPutaway,
      'putawayTime': instance.putawayTime?.toIso8601String(),
      'onlineTime': instance.onlineTime?.toIso8601String(),
      'tendency': instance.tendency,
      'country': instance.country,
      'isFinish': instance.isFinish,
      'sortOrder': instance.sortOrder,
      'viewCount': instance.viewCount,
      'favoriteCount': instance.favoriteCount,
      'chapterCount': instance.chapterCount,
      'tags': instance.tags,
      'labels': instance.labels,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
