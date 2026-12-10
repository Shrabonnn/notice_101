import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/theme/theme_mode_notifier.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  test('theme choice is saved', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    await loadThemeMode();
    expect(themeModeNotifier.value, ThemeMode.system);
    themeModeNotifier.value = ThemeMode.dark;
    await Future<void>.delayed(Duration.zero);
    expect(await SharedPreferencesAsync().getString('theme_mode'), 'dark');
  });
}
