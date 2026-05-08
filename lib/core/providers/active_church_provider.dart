import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _activeChurchKey = 'active_church_id';

final activeChurchProvider =
    AsyncNotifierProvider<ActiveChurchNotifier, String?>(
      ActiveChurchNotifier.new,
    );

class ActiveChurchNotifier extends AsyncNotifier<String?> {
  SharedPreferences? _prefs;

  @override
  Future<String?> build() async {
    _prefs = await SharedPreferences.getInstance();
    return _prefs?.getString(_activeChurchKey);
  }

  Future<void> setActiveChurch(String churchId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _prefs?.setString(_activeChurchKey, churchId);
      return churchId;
    });
  }

  Future<void> clearActiveChurch() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _prefs?.remove(_activeChurchKey);
      return null;
    });
  }
}
