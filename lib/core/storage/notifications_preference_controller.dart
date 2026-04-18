import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_preference_keys.dart';
import 'app_preferences.dart';

part 'notifications_preference_controller.g.dart';

@riverpod
class NotificationsPreferenceController
    extends _$NotificationsPreferenceController {
  @override
  bool build() {
    return ref
            .watch(appPreferencesProvider)
            .getBool(AppPreferenceKeys.notificationsEnabled) ??
        true;
  }

  Future<void> update(bool enabled) async {
    state = enabled;
    await ref
        .read(appPreferencesProvider)
        .setBool(AppPreferenceKeys.notificationsEnabled, enabled);
  }

  Future<void> toggle() async {
    await update(!state);
  }
}
