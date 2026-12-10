import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/network/app_url.dart';
import '../../../../core/network/network_api_services.dart';
import '../../domain/notice.dart';

part 'notice_repository.g.dart';

// One shared repository. Tests can override this with a fake.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => NoticeRepository();

class NoticeRepository {
  NoticeRepository({
    NetworkApiServices? apiServices,
    SharedPreferencesAsync? prefs,
  }) : _apiServices = apiServices ?? NetworkApiServices(),
       _prefs = prefs ?? SharedPreferencesAsync();

  final NetworkApiServices _apiServices;
  final SharedPreferencesAsync _prefs; // read ids survive an app restart
  static const _readKey = 'read_notice_ids';

  Future<List<Notice>> getNoticesApi() async {
    final response = await _apiServices.getApi(AppUrl.notices);
    final notices = (response['notices'] as List)
        .map((item) => Notice.fromJson(item as Map<String, dynamic>))
        .toList();

    // Read if the server says so OR this phone saved it.
    final savedRead = await _savedReadIds();
    return notices
        .map((n) => savedRead.contains(n.id) ? n.copyWith(isRead: true) : n)
        .toList();
  }

  Future<void> markReadApi(String id) async {
    await _apiServices.postApi(AppUrl.markRead(id));
    await _saveRead([id]); // save only after the server said OK
  }
  Future<void> markUnreadApi(String id) async {
    await _apiServices.postApi(AppUrl.markUnread(id));
    final saved = await _savedReadIds()
      ..remove(id);
    await _prefs.setStringList(_readKey, saved.toList());
  }

  Future<void> markAllReadApi(List<String> ids) async {
    await _apiServices.postApi(AppUrl.markAllRead);
    await _saveRead(ids);
  }

  // Debug only: forget what this phone saved as read.
  Future<void> clearSavedRead() => _prefs.remove(_readKey);

  Future<Set<String>> _savedReadIds() async =>
      (await _prefs.getStringList(_readKey) ?? const []).toSet();

  Future<void> _saveRead(List<String> ids) async => _prefs.setStringList(
    _readKey,
    {...await _savedReadIds(), ...ids}.toList(),
  );
}
