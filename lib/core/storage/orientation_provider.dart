import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'orientation_provider.g.dart';

enum OrientationLock {
  auto,
  portrait,
  landscape,
}

@Riverpod(keepAlive: true)
class OrientationController extends _$OrientationController {
  static const _storageKey = 'orientation_lock';

  @override
  Future<OrientationLock> build() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_storageKey);
    if (value != null) {
      return OrientationLock.values.firstWhere(
        (e) => e.name == value,
        orElse: () => OrientationLock.auto,
      );
    }
    return OrientationLock.auto;
  }

  Future<void> setOrientation(OrientationLock orientation) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, orientation.name);
    state = AsyncValue.data(orientation);
    _applyOrientation(orientation);
  }

  void _applyOrientation(OrientationLock orientation) {
    switch (orientation) {
      case OrientationLock.auto:
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
        break;
      case OrientationLock.portrait:
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ]);
        break;
      case OrientationLock.landscape:
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
        break;
    }
  }

  /// Apply saved orientation on app startup
  Future<void> applyOrientation() async {
    final orientation = state.valueOrNull ?? OrientationLock.auto;
    _applyOrientation(orientation);
  }
}


