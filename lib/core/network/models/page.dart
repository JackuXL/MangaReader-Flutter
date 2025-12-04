import 'package:freezed_annotation/freezed_annotation.dart';

part 'page.freezed.dart';
part 'page.g.dart';

@Freezed(genericArgumentFactories: true)
class Page<T> with _$Page<T> {
  const factory Page({
    required int totalPages,
    required int totalElements,
    required bool first,
    required bool last,
    required int size,
    required List<T> content,
    required int number,
    SortObject? sort,
    PageableObject? pageable,
    required int numberOfElements,
    required bool empty,
  }) = _Page;

  factory Page.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$PageFromJson(json, fromJsonT);
}

@freezed
class PageableObject with _$PageableObject {
  const factory PageableObject({
    int? offset,
    SortObject? sort,
    bool? paged,
    bool? unpaged,
    int? pageNumber,
    int? pageSize,
  }) = _PageableObject;

  factory PageableObject.fromJson(Map<String, dynamic> json) => _$PageableObjectFromJson(json);
}

@freezed
class SortObject with _$SortObject {
  const factory SortObject({
    bool? empty,
    bool? sorted,
    bool? unsorted,
  }) = _SortObject;

  factory SortObject.fromJson(Map<String, dynamic> json) => _$SortObjectFromJson(json);
}

