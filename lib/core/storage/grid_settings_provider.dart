import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GridSettings {
  final int portraitColumns;
  final int landscapeColumns;

  const GridSettings({
    this.portraitColumns = 3,
    this.landscapeColumns = 5,
  });

  GridSettings copyWith({
    int? portraitColumns,
    int? landscapeColumns,
  }) {
    return GridSettings(
      portraitColumns: portraitColumns ?? this.portraitColumns,
      landscapeColumns: landscapeColumns ?? this.landscapeColumns,
    );
  }
}

class GridSettingsNotifier extends StateNotifier<GridSettings> {
  static const _portraitKey = 'grid_portrait_columns';
  static const _landscapeKey = 'grid_landscape_columns';

  GridSettingsNotifier() : super(const GridSettings()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final portrait = prefs.getInt(_portraitKey) ?? 3;
    final landscape = prefs.getInt(_landscapeKey) ?? 5;
    state = GridSettings(
      portraitColumns: portrait,
      landscapeColumns: landscape,
    );
  }

  Future<void> setPortraitColumns(int columns) async {
    final clamped = columns.clamp(2, 6);
    state = state.copyWith(portraitColumns: clamped);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_portraitKey, clamped);
  }

  Future<void> setLandscapeColumns(int columns) async {
    final clamped = columns.clamp(3, 10);
    state = state.copyWith(landscapeColumns: clamped);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_landscapeKey, clamped);
  }
}

final gridSettingsProvider =
    StateNotifierProvider<GridSettingsNotifier, GridSettings>((ref) {
  return GridSettingsNotifier();
});

