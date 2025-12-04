// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avatar_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AvatarConfig _$AvatarConfigFromJson(Map<String, dynamic> json) {
  return _AvatarConfig.fromJson(json);
}

/// @nodoc
mixin _$AvatarConfig {
  List<String> get urls => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AvatarConfigCopyWith<AvatarConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AvatarConfigCopyWith<$Res> {
  factory $AvatarConfigCopyWith(
          AvatarConfig value, $Res Function(AvatarConfig) then) =
      _$AvatarConfigCopyWithImpl<$Res, AvatarConfig>;
  @useResult
  $Res call({List<String> urls});
}

/// @nodoc
class _$AvatarConfigCopyWithImpl<$Res, $Val extends AvatarConfig>
    implements $AvatarConfigCopyWith<$Res> {
  _$AvatarConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? urls = null,
  }) {
    return _then(_value.copyWith(
      urls: null == urls
          ? _value.urls
          : urls // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AvatarConfigImplCopyWith<$Res>
    implements $AvatarConfigCopyWith<$Res> {
  factory _$$AvatarConfigImplCopyWith(
          _$AvatarConfigImpl value, $Res Function(_$AvatarConfigImpl) then) =
      __$$AvatarConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> urls});
}

/// @nodoc
class __$$AvatarConfigImplCopyWithImpl<$Res>
    extends _$AvatarConfigCopyWithImpl<$Res, _$AvatarConfigImpl>
    implements _$$AvatarConfigImplCopyWith<$Res> {
  __$$AvatarConfigImplCopyWithImpl(
      _$AvatarConfigImpl _value, $Res Function(_$AvatarConfigImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? urls = null,
  }) {
    return _then(_$AvatarConfigImpl(
      urls: null == urls
          ? _value._urls
          : urls // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AvatarConfigImpl implements _AvatarConfig {
  const _$AvatarConfigImpl({required final List<String> urls}) : _urls = urls;

  factory _$AvatarConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$AvatarConfigImplFromJson(json);

  final List<String> _urls;
  @override
  List<String> get urls {
    if (_urls is EqualUnmodifiableListView) return _urls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_urls);
  }

  @override
  String toString() {
    return 'AvatarConfig(urls: $urls)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AvatarConfigImpl &&
            const DeepCollectionEquality().equals(other._urls, _urls));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_urls));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AvatarConfigImplCopyWith<_$AvatarConfigImpl> get copyWith =>
      __$$AvatarConfigImplCopyWithImpl<_$AvatarConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AvatarConfigImplToJson(
      this,
    );
  }
}

abstract class _AvatarConfig implements AvatarConfig {
  const factory _AvatarConfig({required final List<String> urls}) =
      _$AvatarConfigImpl;

  factory _AvatarConfig.fromJson(Map<String, dynamic> json) =
      _$AvatarConfigImpl.fromJson;

  @override
  List<String> get urls;
  @override
  @JsonKey(ignore: true)
  _$$AvatarConfigImplCopyWith<_$AvatarConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
