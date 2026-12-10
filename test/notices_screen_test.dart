import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/network/mock_api_interceptor.dart';
import 'package:notice_101/core/network/network_api_services.dart';
import 'package:notice_101/features/notices/data/repository/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.empty();
  MockApiInterceptor.checkInternet = false;

  testWidgets('loads, marks read, rolls back with snackbar', (tester) async {
    await tester.runAsync(() async {
      await EasyLocalization.ensureInitialized();
      final dio = Dio()
        ..interceptors.add(
          MockApiInterceptor(
            loadDelay: const Duration(milliseconds: 100),
            saveDelay: const Duration(milliseconds: 50),
          ),
        );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            noticeRepositoryProvider.overrideWithValue(
              NoticeRepository(apiServices: NetworkApiServices(dio: dio)),
            ),
          ],
          child: EasyLocalization(
            supportedLocales: const [Locale('en'), Locale('bn')],
            path: 'assets/translations',
            fallbackLocale: const Locale('en'),
            startLocale: const Locale('en'),
            child: Builder(
              builder: (context) => MaterialApp(
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: context.locale,
                home: const NoticesScreen(),
              ),
            ),
          ),
        ),
      );
      Future<void> settle() async {
        for (var i = 0; i < 20; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
          await tester.pump();
        }
      }

      await settle();
      expect(find.text('Class rescheduled'), findsOneWidget);
      expect(find.text('9:45 AM · Classes'), findsOneWidget);

      MockApiInterceptor.failNextSave = true;
      await tester.tap(find.text('Class rescheduled'));
      await settle();
      expect(find.text("Couldn't mark as read"), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      await tester.tap(find.text('Unread'));
      await tester.tap(find.text('Mark all read'));
      await settle();
      expect(find.text("You're all caught up"), findsOneWidget);
    });
  });
}
