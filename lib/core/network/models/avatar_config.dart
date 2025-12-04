import 'package:freezed_annotation/freezed_annotation.dart';

part 'avatar_config.freezed.dart';
part 'avatar_config.g.dart';

@freezed
class AvatarConfig with _$AvatarConfig {
  const factory AvatarConfig({
    required List<String> urls,
  }) = _AvatarConfig;

  factory AvatarConfig.fromJson(Map<String, dynamic> json) =>
      _$AvatarConfigFromJson(json);
}
