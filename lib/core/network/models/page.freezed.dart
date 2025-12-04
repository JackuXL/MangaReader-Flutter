// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Page<T> _$PageFromJson<T>(
    Map<String, dynamic> json, T Function(Object?) fromJsonT) {
  return _Page<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$Page<T> {
  int get totalPages => throw _privateConstructorUsedError;
  int get totalElements => throw _privateConstructorUsedError;
  bool get first => throw _privateConstructorUsedError;
  bool get last => throw _privateConstructorUsedError;
  int get size => throw _privateConstructorUsedError;
  List<T> get content => throw _privateConstructorUsedError;
  int get number => throw _privateConstructorUsedError;
  SortObject? get sort => throw _privateConstructorUsedError;
  PageableObject? get pageable => throw _privateConstructorUsedError;
  int get numberOfElements => throw _privateConstructorUsedError;
  bool get empty => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PageCopyWith<T, Page<T>> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PageCopyWith<T, $Res> {
  factory $PageCopyWith(Page<T> value, $Res Function(Page<T>) then) =
      _$PageCopyWithImpl<T, $Res, Page<T>>;
  @useResult
  $Res call(
      {int totalPages,
      int totalElements,
      bool first,
      bool last,
      int size,
      List<T> content,
      int number,
      SortObject? sort,
      PageableObject? pageable,
      int numberOfElements,
      bool empty});

  $SortObjectCopyWith<$Res>? get sort;
  $PageableObjectCopyWith<$Res>? get pageable;
}

/// @nodoc
class _$PageCopyWithImpl<T, $Res, $Val extends Page<T>>
    implements $PageCopyWith<T, $Res> {
  _$PageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalPages = null,
    Object? totalElements = null,
    Object? first = null,
    Object? last = null,
    Object? size = null,
    Object? content = null,
    Object? number = null,
    Object? sort = freezed,
    Object? pageable = freezed,
    Object? numberOfElements = null,
    Object? empty = null,
  }) {
    return _then(_value.copyWith(
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      totalElements: null == totalElements
          ? _value.totalElements
          : totalElements // ignore: cast_nullable_to_non_nullable
              as int,
      first: null == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as bool,
      last: null == last
          ? _value.last
          : last // ignore: cast_nullable_to_non_nullable
              as bool,
      size: null == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as int,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as List<T>,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as int,
      sort: freezed == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as SortObject?,
      pageable: freezed == pageable
          ? _value.pageable
          : pageable // ignore: cast_nullable_to_non_nullable
              as PageableObject?,
      numberOfElements: null == numberOfElements
          ? _value.numberOfElements
          : numberOfElements // ignore: cast_nullable_to_non_nullable
              as int,
      empty: null == empty
          ? _value.empty
          : empty // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SortObjectCopyWith<$Res>? get sort {
    if (_value.sort == null) {
      return null;
    }

    return $SortObjectCopyWith<$Res>(_value.sort!, (value) {
      return _then(_value.copyWith(sort: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PageableObjectCopyWith<$Res>? get pageable {
    if (_value.pageable == null) {
      return null;
    }

    return $PageableObjectCopyWith<$Res>(_value.pageable!, (value) {
      return _then(_value.copyWith(pageable: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PageImplCopyWith<T, $Res> implements $PageCopyWith<T, $Res> {
  factory _$$PageImplCopyWith(
          _$PageImpl<T> value, $Res Function(_$PageImpl<T>) then) =
      __$$PageImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call(
      {int totalPages,
      int totalElements,
      bool first,
      bool last,
      int size,
      List<T> content,
      int number,
      SortObject? sort,
      PageableObject? pageable,
      int numberOfElements,
      bool empty});

  @override
  $SortObjectCopyWith<$Res>? get sort;
  @override
  $PageableObjectCopyWith<$Res>? get pageable;
}

/// @nodoc
class __$$PageImplCopyWithImpl<T, $Res>
    extends _$PageCopyWithImpl<T, $Res, _$PageImpl<T>>
    implements _$$PageImplCopyWith<T, $Res> {
  __$$PageImplCopyWithImpl(
      _$PageImpl<T> _value, $Res Function(_$PageImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalPages = null,
    Object? totalElements = null,
    Object? first = null,
    Object? last = null,
    Object? size = null,
    Object? content = null,
    Object? number = null,
    Object? sort = freezed,
    Object? pageable = freezed,
    Object? numberOfElements = null,
    Object? empty = null,
  }) {
    return _then(_$PageImpl<T>(
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      totalElements: null == totalElements
          ? _value.totalElements
          : totalElements // ignore: cast_nullable_to_non_nullable
              as int,
      first: null == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as bool,
      last: null == last
          ? _value.last
          : last // ignore: cast_nullable_to_non_nullable
              as bool,
      size: null == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as int,
      content: null == content
          ? _value._content
          : content // ignore: cast_nullable_to_non_nullable
              as List<T>,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as int,
      sort: freezed == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as SortObject?,
      pageable: freezed == pageable
          ? _value.pageable
          : pageable // ignore: cast_nullable_to_non_nullable
              as PageableObject?,
      numberOfElements: null == numberOfElements
          ? _value.numberOfElements
          : numberOfElements // ignore: cast_nullable_to_non_nullable
              as int,
      empty: null == empty
          ? _value.empty
          : empty // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _$PageImpl<T> implements _Page<T> {
  const _$PageImpl(
      {required this.totalPages,
      required this.totalElements,
      required this.first,
      required this.last,
      required this.size,
      required final List<T> content,
      required this.number,
      this.sort,
      this.pageable,
      required this.numberOfElements,
      required this.empty})
      : _content = content;

  factory _$PageImpl.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$$PageImplFromJson(json, fromJsonT);

  @override
  final int totalPages;
  @override
  final int totalElements;
  @override
  final bool first;
  @override
  final bool last;
  @override
  final int size;
  final List<T> _content;
  @override
  List<T> get content {
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_content);
  }

  @override
  final int number;
  @override
  final SortObject? sort;
  @override
  final PageableObject? pageable;
  @override
  final int numberOfElements;
  @override
  final bool empty;

  @override
  String toString() {
    return 'Page<$T>(totalPages: $totalPages, totalElements: $totalElements, first: $first, last: $last, size: $size, content: $content, number: $number, sort: $sort, pageable: $pageable, numberOfElements: $numberOfElements, empty: $empty)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PageImpl<T> &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.totalElements, totalElements) ||
                other.totalElements == totalElements) &&
            (identical(other.first, first) || other.first == first) &&
            (identical(other.last, last) || other.last == last) &&
            (identical(other.size, size) || other.size == size) &&
            const DeepCollectionEquality().equals(other._content, _content) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.pageable, pageable) ||
                other.pageable == pageable) &&
            (identical(other.numberOfElements, numberOfElements) ||
                other.numberOfElements == numberOfElements) &&
            (identical(other.empty, empty) || other.empty == empty));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalPages,
      totalElements,
      first,
      last,
      size,
      const DeepCollectionEquality().hash(_content),
      number,
      sort,
      pageable,
      numberOfElements,
      empty);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PageImplCopyWith<T, _$PageImpl<T>> get copyWith =>
      __$$PageImplCopyWithImpl<T, _$PageImpl<T>>(this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$PageImplToJson<T>(this, toJsonT);
  }
}

abstract class _Page<T> implements Page<T> {
  const factory _Page(
      {required final int totalPages,
      required final int totalElements,
      required final bool first,
      required final bool last,
      required final int size,
      required final List<T> content,
      required final int number,
      final SortObject? sort,
      final PageableObject? pageable,
      required final int numberOfElements,
      required final bool empty}) = _$PageImpl<T>;

  factory _Page.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =
      _$PageImpl<T>.fromJson;

  @override
  int get totalPages;
  @override
  int get totalElements;
  @override
  bool get first;
  @override
  bool get last;
  @override
  int get size;
  @override
  List<T> get content;
  @override
  int get number;
  @override
  SortObject? get sort;
  @override
  PageableObject? get pageable;
  @override
  int get numberOfElements;
  @override
  bool get empty;
  @override
  @JsonKey(ignore: true)
  _$$PageImplCopyWith<T, _$PageImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

PageableObject _$PageableObjectFromJson(Map<String, dynamic> json) {
  return _PageableObject.fromJson(json);
}

/// @nodoc
mixin _$PageableObject {
  int? get offset => throw _privateConstructorUsedError;
  SortObject? get sort => throw _privateConstructorUsedError;
  bool? get paged => throw _privateConstructorUsedError;
  bool? get unpaged => throw _privateConstructorUsedError;
  int? get pageNumber => throw _privateConstructorUsedError;
  int? get pageSize => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PageableObjectCopyWith<PageableObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PageableObjectCopyWith<$Res> {
  factory $PageableObjectCopyWith(
          PageableObject value, $Res Function(PageableObject) then) =
      _$PageableObjectCopyWithImpl<$Res, PageableObject>;
  @useResult
  $Res call(
      {int? offset,
      SortObject? sort,
      bool? paged,
      bool? unpaged,
      int? pageNumber,
      int? pageSize});

  $SortObjectCopyWith<$Res>? get sort;
}

/// @nodoc
class _$PageableObjectCopyWithImpl<$Res, $Val extends PageableObject>
    implements $PageableObjectCopyWith<$Res> {
  _$PageableObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? offset = freezed,
    Object? sort = freezed,
    Object? paged = freezed,
    Object? unpaged = freezed,
    Object? pageNumber = freezed,
    Object? pageSize = freezed,
  }) {
    return _then(_value.copyWith(
      offset: freezed == offset
          ? _value.offset
          : offset // ignore: cast_nullable_to_non_nullable
              as int?,
      sort: freezed == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as SortObject?,
      paged: freezed == paged
          ? _value.paged
          : paged // ignore: cast_nullable_to_non_nullable
              as bool?,
      unpaged: freezed == unpaged
          ? _value.unpaged
          : unpaged // ignore: cast_nullable_to_non_nullable
              as bool?,
      pageNumber: freezed == pageNumber
          ? _value.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      pageSize: freezed == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SortObjectCopyWith<$Res>? get sort {
    if (_value.sort == null) {
      return null;
    }

    return $SortObjectCopyWith<$Res>(_value.sort!, (value) {
      return _then(_value.copyWith(sort: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PageableObjectImplCopyWith<$Res>
    implements $PageableObjectCopyWith<$Res> {
  factory _$$PageableObjectImplCopyWith(_$PageableObjectImpl value,
          $Res Function(_$PageableObjectImpl) then) =
      __$$PageableObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? offset,
      SortObject? sort,
      bool? paged,
      bool? unpaged,
      int? pageNumber,
      int? pageSize});

  @override
  $SortObjectCopyWith<$Res>? get sort;
}

/// @nodoc
class __$$PageableObjectImplCopyWithImpl<$Res>
    extends _$PageableObjectCopyWithImpl<$Res, _$PageableObjectImpl>
    implements _$$PageableObjectImplCopyWith<$Res> {
  __$$PageableObjectImplCopyWithImpl(
      _$PageableObjectImpl _value, $Res Function(_$PageableObjectImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? offset = freezed,
    Object? sort = freezed,
    Object? paged = freezed,
    Object? unpaged = freezed,
    Object? pageNumber = freezed,
    Object? pageSize = freezed,
  }) {
    return _then(_$PageableObjectImpl(
      offset: freezed == offset
          ? _value.offset
          : offset // ignore: cast_nullable_to_non_nullable
              as int?,
      sort: freezed == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as SortObject?,
      paged: freezed == paged
          ? _value.paged
          : paged // ignore: cast_nullable_to_non_nullable
              as bool?,
      unpaged: freezed == unpaged
          ? _value.unpaged
          : unpaged // ignore: cast_nullable_to_non_nullable
              as bool?,
      pageNumber: freezed == pageNumber
          ? _value.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      pageSize: freezed == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PageableObjectImpl implements _PageableObject {
  const _$PageableObjectImpl(
      {this.offset,
      this.sort,
      this.paged,
      this.unpaged,
      this.pageNumber,
      this.pageSize});

  factory _$PageableObjectImpl.fromJson(Map<String, dynamic> json) =>
      _$$PageableObjectImplFromJson(json);

  @override
  final int? offset;
  @override
  final SortObject? sort;
  @override
  final bool? paged;
  @override
  final bool? unpaged;
  @override
  final int? pageNumber;
  @override
  final int? pageSize;

  @override
  String toString() {
    return 'PageableObject(offset: $offset, sort: $sort, paged: $paged, unpaged: $unpaged, pageNumber: $pageNumber, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PageableObjectImpl &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.paged, paged) || other.paged == paged) &&
            (identical(other.unpaged, unpaged) || other.unpaged == unpaged) &&
            (identical(other.pageNumber, pageNumber) ||
                other.pageNumber == pageNumber) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, offset, sort, paged, unpaged, pageNumber, pageSize);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PageableObjectImplCopyWith<_$PageableObjectImpl> get copyWith =>
      __$$PageableObjectImplCopyWithImpl<_$PageableObjectImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PageableObjectImplToJson(
      this,
    );
  }
}

abstract class _PageableObject implements PageableObject {
  const factory _PageableObject(
      {final int? offset,
      final SortObject? sort,
      final bool? paged,
      final bool? unpaged,
      final int? pageNumber,
      final int? pageSize}) = _$PageableObjectImpl;

  factory _PageableObject.fromJson(Map<String, dynamic> json) =
      _$PageableObjectImpl.fromJson;

  @override
  int? get offset;
  @override
  SortObject? get sort;
  @override
  bool? get paged;
  @override
  bool? get unpaged;
  @override
  int? get pageNumber;
  @override
  int? get pageSize;
  @override
  @JsonKey(ignore: true)
  _$$PageableObjectImplCopyWith<_$PageableObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SortObject _$SortObjectFromJson(Map<String, dynamic> json) {
  return _SortObject.fromJson(json);
}

/// @nodoc
mixin _$SortObject {
  bool? get empty => throw _privateConstructorUsedError;
  bool? get sorted => throw _privateConstructorUsedError;
  bool? get unsorted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SortObjectCopyWith<SortObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SortObjectCopyWith<$Res> {
  factory $SortObjectCopyWith(
          SortObject value, $Res Function(SortObject) then) =
      _$SortObjectCopyWithImpl<$Res, SortObject>;
  @useResult
  $Res call({bool? empty, bool? sorted, bool? unsorted});
}

/// @nodoc
class _$SortObjectCopyWithImpl<$Res, $Val extends SortObject>
    implements $SortObjectCopyWith<$Res> {
  _$SortObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? empty = freezed,
    Object? sorted = freezed,
    Object? unsorted = freezed,
  }) {
    return _then(_value.copyWith(
      empty: freezed == empty
          ? _value.empty
          : empty // ignore: cast_nullable_to_non_nullable
              as bool?,
      sorted: freezed == sorted
          ? _value.sorted
          : sorted // ignore: cast_nullable_to_non_nullable
              as bool?,
      unsorted: freezed == unsorted
          ? _value.unsorted
          : unsorted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SortObjectImplCopyWith<$Res>
    implements $SortObjectCopyWith<$Res> {
  factory _$$SortObjectImplCopyWith(
          _$SortObjectImpl value, $Res Function(_$SortObjectImpl) then) =
      __$$SortObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool? empty, bool? sorted, bool? unsorted});
}

/// @nodoc
class __$$SortObjectImplCopyWithImpl<$Res>
    extends _$SortObjectCopyWithImpl<$Res, _$SortObjectImpl>
    implements _$$SortObjectImplCopyWith<$Res> {
  __$$SortObjectImplCopyWithImpl(
      _$SortObjectImpl _value, $Res Function(_$SortObjectImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? empty = freezed,
    Object? sorted = freezed,
    Object? unsorted = freezed,
  }) {
    return _then(_$SortObjectImpl(
      empty: freezed == empty
          ? _value.empty
          : empty // ignore: cast_nullable_to_non_nullable
              as bool?,
      sorted: freezed == sorted
          ? _value.sorted
          : sorted // ignore: cast_nullable_to_non_nullable
              as bool?,
      unsorted: freezed == unsorted
          ? _value.unsorted
          : unsorted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SortObjectImpl implements _SortObject {
  const _$SortObjectImpl({this.empty, this.sorted, this.unsorted});

  factory _$SortObjectImpl.fromJson(Map<String, dynamic> json) =>
      _$$SortObjectImplFromJson(json);

  @override
  final bool? empty;
  @override
  final bool? sorted;
  @override
  final bool? unsorted;

  @override
  String toString() {
    return 'SortObject(empty: $empty, sorted: $sorted, unsorted: $unsorted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SortObjectImpl &&
            (identical(other.empty, empty) || other.empty == empty) &&
            (identical(other.sorted, sorted) || other.sorted == sorted) &&
            (identical(other.unsorted, unsorted) ||
                other.unsorted == unsorted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, empty, sorted, unsorted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SortObjectImplCopyWith<_$SortObjectImpl> get copyWith =>
      __$$SortObjectImplCopyWithImpl<_$SortObjectImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SortObjectImplToJson(
      this,
    );
  }
}

abstract class _SortObject implements SortObject {
  const factory _SortObject(
      {final bool? empty,
      final bool? sorted,
      final bool? unsorted}) = _$SortObjectImpl;

  factory _SortObject.fromJson(Map<String, dynamic> json) =
      _$SortObjectImpl.fromJson;

  @override
  bool? get empty;
  @override
  bool? get sorted;
  @override
  bool? get unsorted;
  @override
  @JsonKey(ignore: true)
  _$$SortObjectImplCopyWith<_$SortObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
