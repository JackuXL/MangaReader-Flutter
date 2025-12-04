// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PageImpl<T> _$$PageImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    _$PageImpl<T>(
      totalPages: (json['totalPages'] as num).toInt(),
      totalElements: (json['totalElements'] as num).toInt(),
      first: json['first'] as bool,
      last: json['last'] as bool,
      size: (json['size'] as num).toInt(),
      content: (json['content'] as List<dynamic>).map(fromJsonT).toList(),
      number: (json['number'] as num).toInt(),
      sort: json['sort'] == null
          ? null
          : SortObject.fromJson(json['sort'] as Map<String, dynamic>),
      pageable: json['pageable'] == null
          ? null
          : PageableObject.fromJson(json['pageable'] as Map<String, dynamic>),
      numberOfElements: (json['numberOfElements'] as num).toInt(),
      empty: json['empty'] as bool,
    );

Map<String, dynamic> _$$PageImplToJson<T>(
  _$PageImpl<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'totalPages': instance.totalPages,
      'totalElements': instance.totalElements,
      'first': instance.first,
      'last': instance.last,
      'size': instance.size,
      'content': instance.content.map(toJsonT).toList(),
      'number': instance.number,
      'sort': instance.sort,
      'pageable': instance.pageable,
      'numberOfElements': instance.numberOfElements,
      'empty': instance.empty,
    };

_$PageableObjectImpl _$$PageableObjectImplFromJson(Map<String, dynamic> json) =>
    _$PageableObjectImpl(
      offset: (json['offset'] as num?)?.toInt(),
      sort: json['sort'] == null
          ? null
          : SortObject.fromJson(json['sort'] as Map<String, dynamic>),
      paged: json['paged'] as bool?,
      unpaged: json['unpaged'] as bool?,
      pageNumber: (json['pageNumber'] as num?)?.toInt(),
      pageSize: (json['pageSize'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$PageableObjectImplToJson(
        _$PageableObjectImpl instance) =>
    <String, dynamic>{
      'offset': instance.offset,
      'sort': instance.sort,
      'paged': instance.paged,
      'unpaged': instance.unpaged,
      'pageNumber': instance.pageNumber,
      'pageSize': instance.pageSize,
    };

_$SortObjectImpl _$$SortObjectImplFromJson(Map<String, dynamic> json) =>
    _$SortObjectImpl(
      empty: json['empty'] as bool?,
      sorted: json['sorted'] as bool?,
      unsorted: json['unsorted'] as bool?,
    );

Map<String, dynamic> _$$SortObjectImplToJson(_$SortObjectImpl instance) =>
    <String, dynamic>{
      'empty': instance.empty,
      'sorted': instance.sorted,
      'unsorted': instance.unsorted,
    };
