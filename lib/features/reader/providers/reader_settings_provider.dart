import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reader_settings_provider.g.dart';

enum ReaderMode { webtoon, vertical, horizontalRtl, horizontalLtr }

enum ScaleType { contain, cover, fitWidth, fitHeight }

@riverpod
class ReaderSettings extends _$ReaderSettings {
  @override
  ReaderSettingsState build() {
    return const ReaderSettingsState();
  }

  void setMode(ReaderMode mode) {
    state = state.copyWith(mode: mode);
  }

  void setScaleType(ScaleType type) {
    state = state.copyWith(scaleType: type);
  }

  void setBrightness(double brightness) {
    state = state.copyWith(brightness: brightness);
  }

  void setGrayScale(bool value) {
    state = state.copyWith(grayScale: value);
  }

  void setBackgroundColor(int colorValue) {
    state = state.copyWith(backgroundColor: colorValue);
  }

  void setSkipDuplicates(bool value) {
    state = state.copyWith(skipDuplicates: value);
  }

  void setLowQualityMode(bool value) {
    state = state.copyWith(lowQualityMode: value);
  }
}

class ReaderSettingsState {
  final ReaderMode mode;
  final ScaleType scaleType;
  final double brightness;
  final bool grayScale;
  final int
      backgroundColor; // Store as int to avoid Color dependency issues in non-UI parts if needed, but simple here.
  final bool skipDuplicates;
  final bool lowQualityMode;

  const ReaderSettingsState({
    this.mode = ReaderMode.webtoon,
    this.scaleType = ScaleType.contain,
    this.brightness = 1.0,
    this.grayScale = false,
    this.backgroundColor = 0xFF000000, // Colors.black.value
    this.skipDuplicates = false,
    this.lowQualityMode = false,
  });

  ReaderSettingsState copyWith({
    ReaderMode? mode,
    ScaleType? scaleType,
    double? brightness,
    bool? grayScale,
    int? backgroundColor,
    bool? skipDuplicates,
    bool? lowQualityMode,
  }) {
    return ReaderSettingsState(
      mode: mode ?? this.mode,
      scaleType: scaleType ?? this.scaleType,
      brightness: brightness ?? this.brightness,
      grayScale: grayScale ?? this.grayScale,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      skipDuplicates: skipDuplicates ?? this.skipDuplicates,
      lowQualityMode: lowQualityMode ?? this.lowQualityMode,
    );
  }
}
