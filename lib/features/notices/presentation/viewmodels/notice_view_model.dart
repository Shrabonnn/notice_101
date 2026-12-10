import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/api_exception.dart';
import '../../data/repository/notice_repository.dart';
import '../../domain/notice.dart';
import '../models/notice_filter.dart';

part 'notice_view_model.freezed.dart';
part 'notice_view_model.g.dart';

// All fields the screen reads (Storio: the fields inside ChangeNotifier).
@freezed
abstract class NoticeState with _$NoticeState {
  const factory NoticeState({
    @Default(true) bool loading,
    String? errorMessage,
    @Default([]) List<Notice> noticeList,
    @Default(NoticeFilter.all) NoticeFilter filter,
    String? expandedId, // the open card
  }) = _NoticeState;

  const NoticeState._();

  int get unreadCount => noticeList.where((n) => !n.isRead).length;

  List<Notice> get visibleList => noticeList.where(_matchesFilter).toList();

  bool _matchesFilter(Notice n) => switch (filter) {
    NoticeFilter.all => true,
    NoticeFilter.unread => !n.isRead,
    NoticeFilter.exams => n.category == NoticeCategory.exams,
    NoticeFilter.classes => n.category == NoticeCategory.classes,
    NoticeFilter.general => n.category == NoticeCategory.general,
  };
}
// extends ChangeNotifier         ->  extends _$NoticeViewModel
// _loading = true; notify...()   ->  state = state.copyWith(loading: true)
// context.watch<NoticeViewModel>() -> ref.watch(noticeViewModelProvider)
// context.read<NoticeViewModel>()  -> ref.read(noticeViewModelProvider.notifier)
@Riverpod(keepAlive: true)
class NoticeViewModel extends _$NoticeViewModel {
  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  // Double-tap guard: ids being saved right now.
  final _saving = <String>{};
  bool _savingAll = false;

  // First state. Starts loading right away.
  @override
  NoticeState build() {
    Future.microtask(getNoticesApi);
    return const NoticeState();
  }

  // ---------------- LOAD ----------------

  Future<void> getNoticesApi() async {
    // Skeleton only when there is nothing to show yet.
    state = state.copyWith(
      loading: state.noticeList.isEmpty,
      errorMessage: null,
    );
    try {
      final notices = await _repository.getNoticesApi();
      state = state.copyWith(loading: false, noticeList: notices);
    } on ApiException catch (e) {
      debugPrint('NOTICE ERROR: $e');
      state = state.copyWith(loading: false, errorMessage: e.message);
    }
  }

  // Debug only: everything unread again, then load fresh.
  Future<void> resetReadState() async {
    await _repository.clearSavedRead();
    state = const NoticeState();
    await getNoticesApi();
  }

  // ---------------- UI ----------------

  void selectFilter(NoticeFilter filter) =>
      state = state.copyWith(filter: filter);

  void toggleExpanded(String id) =>
      state = state.copyWith(expandedId: state.expandedId == id ? null : id);

  // ---------------- ACTIONS ----------------

  // Optimistic: show as read now, call the API, undo if it fails.
  // Returns false on failure so the screen can show the Retry snackbar.
  Future<bool> markRead(String id) => _saveRead(id, true);

  Future<bool> markUnread(String id) => _saveRead(id, false);

  // Optimistic: change it now, call the API, undo if it fails.
  // Returns false on failure so the screen can show the Retry snackbar.
  Future<bool> _saveRead(String id, bool isRead) async {
    final notice = state.noticeList.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead == isRead || _saving.contains(id)) {
      return true;
    }

    _saving.add(id);
    _setRead({id}, isRead);
    try {
      isRead
          ? await _repository.markReadApi(id)
          : await _repository.markUnreadApi(id);
      return true;
    } on ApiException {
      _setRead({id}, !isRead); // rollback
      return false;
    } finally {
      _saving.remove(id);
    }
  }

  Future<bool> markAllRead() async {
    final ids = {
      for (final n in state.noticeList)
        if (!n.isRead) n.id,
    };
    if (ids.isEmpty || _savingAll) return true;

    _savingAll = true;
    _setRead(ids, true);
    try {
      await _repository.markAllReadApi(ids.toList());
      return true;
    } on ApiException {
      _setRead(ids, false); // rollback
      return false;
    } finally {
      _savingAll = false;
    }
  }

  void _setRead(Set<String> ids, bool isRead) {
    state = state.copyWith(
      noticeList: [
        for (final n in state.noticeList)
          ids.contains(n.id) ? n.copyWith(isRead: isRead) : n,
      ],
    );
  }
}
