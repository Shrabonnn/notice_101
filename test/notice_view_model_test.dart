import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/network/mock_api_interceptor.dart';
import 'package:notice_101/features/notices/presentation/models/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/viewmodels/notice_view_model.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.empty();
  MockApiInterceptor.checkInternet = false;
  test('flow', () async {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    c.read(noticeViewModelProvider);
    expect(c.read(noticeViewModelProvider).loading, isTrue);
    for (var i = 0; i < 80 && c.read(noticeViewModelProvider).loading; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    var s = c.read(noticeViewModelProvider);
    expect(s.noticeList, hasLength(12));
    expect(s.unreadCount, 7);
    final vm = c.read(noticeViewModelProvider.notifier);
    MockApiInterceptor.failNextSave = true;
    final f = vm.markRead('n_001');
    expect(c.read(noticeViewModelProvider).unreadCount, 6);
    expect(await f, isFalse);
    expect(c.read(noticeViewModelProvider).unreadCount, 7);
    expect(await vm.markRead('n_001'), isTrue);
    vm.selectFilter(NoticeFilter.unread);
    expect(c.read(noticeViewModelProvider).visibleList, hasLength(6));
    expect(await vm.markAllRead(), isTrue);
    expect(c.read(noticeViewModelProvider).unreadCount, 0);
    MockApiInterceptor.resetData();
    await vm.resetReadState();
    expect(c.read(noticeViewModelProvider).unreadCount, 7);
    MockApiInterceptor.failNextLoad = true;
    await vm.getNoticesApi();
    expect(c.read(noticeViewModelProvider).errorMessage, isNotNull);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
