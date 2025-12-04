// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BannerItemImpl _$$BannerItemImplFromJson(Map<String, dynamic> json) =>
    _$BannerItemImpl(
      imageUrl: json['imageUrl'] as String,
      title: json['title'] as String,
      link: json['link'] as String?,
      mangaId: (json['mangaId'] as num?)?.toInt(),
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      enabled: json['enabled'] as bool? ?? true,
    );

Map<String, dynamic> _$$BannerItemImplToJson(_$BannerItemImpl instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
      'title': instance.title,
      'link': instance.link,
      'mangaId': instance.mangaId,
      'sortOrder': instance.sortOrder,
      'enabled': instance.enabled,
    };
