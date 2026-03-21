import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'app_preferences.dart';

part 'notifications_preference_controller.g.dart';

const _notificationsEnabledKey = 'app.notificationsEnabled';

@riverpod
class NotificationsPreferenceController
    extends _$NotificationsPreferenceController {
  @override
  bool build() {
    return ref.watch(appPreferencesProvider).getBool(_notificationsEnabledKey) ??
        true;
  }

  Future<void> update(bool enabled) async {
    state = enabled;
    await ref
        .read(appPreferencesProvider)
        .setBool(_notificationsEnabledKey, enabled);
  }

  Future<void> toggle() async {
    await update(!state);
  }
}
