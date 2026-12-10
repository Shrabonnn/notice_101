import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/theme_ext.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/time_format.dart';
import '../../../../core/widgets/app_options_menu.dart';
import '../../domain/notice.dart';
import '../models/notice_filter.dart';
import '../viewmodels/notice_view_model.dart';
import '../widgets/debug_fail_menu.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_list_skeleton.dart';
import '../widgets/notice_state_view.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Storio: context.watch<NoticeViewModel>()
    final state = ref.watch(noticeViewModelProvider);
    // Storio: context.read<NoticeViewModel>()
    final viewModel = ref.read(noticeViewModelProvider.notifier);

    // A refresh failed but old notices are still on screen: tell with a snackbar.
    ref.listen(noticeViewModelProvider.select((s) => s.errorMessage), (
        _,
        error,
        ) {
      if (error != null && state.noticeList.isNotEmpty) {
        _showSnack(
          context,
          'error.refresh_failed'.tr(),
          viewModel.getNoticesApi,
        );
      }
    });

    final hasList = state.noticeList.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text('notices.title'.tr()),
        actions: [
          if (hasList)
            TextButton(
              onPressed: state.unreadCount == 0
                  ? null
                  : () => _markAllRead(context, viewModel),
              child: Text('notices.mark_all_read'.tr()),
            ),
          if (kDebugMode) const DebugFailMenu(),
          const LanguageToggleButton(),
          const ThemeToggleButton(),
          const SizedBox(width: AppSizes.tinyGap),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (hasList) ...[
              Align(
                alignment: Alignment.centerLeft,
                child: NoticeFilterBar(
                  selected: state.filter,
                  unreadCount: state.unreadCount,
                  onSelected: viewModel.selectFilter,
                ),
              ),
              const SizedBox(height: AppSizes.smallPadding),
            ],
            Expanded(
              child: RefreshIndicator(
                onRefresh: viewModel.getNoticesApi,
                child: _body(context, state, viewModel),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(
      BuildContext context,
      NoticeState state,
      NoticeViewModel viewModel,
      ) {
    if (state.loading) return const NoticeListSkeleton();

    if (state.noticeList.isEmpty) {
      return state.errorMessage != null
          ? NoticeStateView.error(onRetry: viewModel.getNoticesApi)
          : const NoticeStateView.empty();
    }

    final list = state.visibleList;
    if (list.isEmpty) {
      return state.filter == NoticeFilter.unread
          ? const NoticeStateView.caughtUp()
          : const NoticeStateView.empty();
    }

    final lang = context.locale.languageCode;
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: AppSizes.pagePadding,
      itemCount: list.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSizes.itemGap),
      itemBuilder: (context, i) {
        final notice = list[i];
        // Swipe either way: toggle read / unread. The card stays in the list.
        return Dismissible(
          key: ValueKey(notice.id),
          background: _SwipeBackground(
            isRead: notice.isRead,
            alignment: Alignment.centerLeft,
          ),
          secondaryBackground: _SwipeBackground(
            isRead: notice.isRead,
            alignment: Alignment.centerRight,
          ),
          confirmDismiss: (_) async {
            _swipeToggle(context, viewModel, notice);
            return false;
          },
          child: NoticeCard(
            title: notice.title(lang),
            body: notice.body(lang),
            meta:
            '${formatTime(notice.publishedAt, lang)} · '
                '${'category.${notice.category.name}'.tr()}',
            icon: _categoryIcon(notice.category),
            isRead: notice.isRead,
            isExpanded: state.expandedId == notice.id,
            onTap: () {
              viewModel.toggleExpanded(notice.id);
              if (!notice.isRead) _markRead(context, viewModel, notice.id);
            },
          ),
        );
      },
    );
  }

  // Swipe: change now and offer Undo. If the save fails, offer Retry instead.
  Future<void> _swipeToggle(
      BuildContext context,
      NoticeViewModel viewModel,
      Notice notice,
      ) async {
    final makeRead = !notice.isRead;
    Future<bool> save(bool read) =>
        read ? viewModel.markRead(notice.id) : viewModel.markUnread(notice.id);

    _showSnack(
      context,
      (makeRead ? 'snackbar.marked_read' : 'snackbar.marked_unread').tr(),
          () => save(!makeRead),
      actionKey: 'snackbar.undo',
    );
    final ok = await save(makeRead);
    if (!ok && context.mounted) {
      _showSnack(
        context,
        (makeRead ? 'snackbar.mark_read_failed' : 'snackbar.mark_unread_failed')
            .tr(),
            () => _swipeToggle(context, viewModel, notice),
      );
    }
  }

  Future<void> _markRead(
      BuildContext context,
      NoticeViewModel viewModel,
      String id,
      ) async {
    final ok = await viewModel.markRead(id);
    if (!ok && context.mounted) {
      _showSnack(
        context,
        'snackbar.mark_read_failed'.tr(),
            () => _markRead(context, viewModel, id),
      );
    }
  }

  Future<void> _markAllRead(
      BuildContext context,
      NoticeViewModel viewModel,
      ) async {
    final ok = await viewModel.markAllRead();
    if (!ok && context.mounted) {
      _showSnack(
        context,
        'snackbar.mark_all_failed'.tr(),
            () => _markAllRead(context, viewModel),
      );
    }
  }

  void _showSnack(
      BuildContext context,
      String message,
      VoidCallback onAction, {
        String actionKey = 'snackbar.retry',
      }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 4),
          persist: false,
          action: SnackBarAction(label: actionKey.tr(), onPressed: onAction),
        ),
      );
  }

  IconData _categoryIcon(NoticeCategory category) => switch (category) {
    NoticeCategory.exams => Icons.assignment_outlined,
    NoticeCategory.classes => Icons.videocam_outlined,
    NoticeCategory.general => Icons.campaign_outlined,
  };
}

// Shown behind the card while swiping.
class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.isRead, required this.alignment});

  final bool isRead;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final color = context.appColor;
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.sectionGap),
      decoration: BoxDecoration(
        color: color.primarySoft,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isRead
                ? Icons.mark_email_unread_outlined
                : Icons.mark_email_read_outlined,
            color: color.primary,
          ),
          const SizedBox(width: AppSizes.smallPadding),
          Text(
            (isRead ? 'swipe.mark_unread' : 'swipe.mark_read').tr(),
            style: TextStyle(
              color: color.primary,
              fontSize: AppSizes.label,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}