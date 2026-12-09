import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/app_sizes.dart';
import '../../../../core/widgets/app_options_menu.dart';
import '../models/notice_filter.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_list_skeleton.dart';
import '../widgets/notice_state_view.dart';

// PHASE 1 ONLY: static preview. No data layer yet, so a few fixed sample
// cards + plain setState. Change `_preview` to see loading / empty / error.
// Phase 3 replaces all of this with Riverpod providers.
enum _Preview { list, loading, empty, error }

const _preview = _Preview.list;

class _SampleNotice {
  const _SampleNotice(
    this.id,
    this.title,
    this.body,
    this.meta,
    this.icon, {
    required this.isRead,
  });
  final String id;
  final String title;
  final String body;
  final String meta;
  final IconData icon;
  final bool isRead;
}

const _samples = [
  _SampleNotice(
    'n_003',
    'Exam reminder',
    'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
    '2 h ago · Exams',
    Icons.campaign_outlined,
    isRead: false,
  ),
  _SampleNotice(
    'n_001',
    'Class rescheduled',
    "Tomorrow's Math class moves from 4 PM to 5 PM.",
    'Yesterday · Classes',
    Icons.videocam_outlined,
    isRead: false,
  ),
  _SampleNotice(
    'n_002',
    'Holiday notice',
    'Classes will be off on Monday for the national holiday.',
    'Mon · General',
    Icons.description_outlined,
    isRead: true,
  ),
];

class NoticesScreen extends StatefulWidget {
  const NoticesScreen({super.key});

  @override
  State<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends State<NoticesScreen> {
  NoticeFilter _filter = NoticeFilter.all;
  String? _expandedId;

  @override
  Widget build(BuildContext context) {
    final unread = _samples.where((n) => !n.isRead).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('notices.title'.tr()),
        actions: [
          if (_preview == _Preview.list)
            TextButton(
              onPressed: () {},
              child: Text('notices.mark_all_read'.tr()),
            ),
          const LanguageToggleButton(),
          const ThemeToggleButton(),
          const SizedBox(width: AppSizes.tinyGap),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (_preview == _Preview.list) ...[
              Align(
                alignment: Alignment.centerLeft,
                child: NoticeFilterBar(
                  selected: _filter,
                  unreadCount: unread,
                  onSelected: (f) => setState(() => _filter = f),
                ),
              ),
              const SizedBox(height: AppSizes.smallPadding),
            ],
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {},
                child: switch (_preview) {
                  _Preview.loading => const NoticeListSkeleton(),
                  _Preview.empty => const NoticeStateView.empty(),
                  _Preview.error => NoticeStateView.error(onRetry: () {}),
                  _Preview.list => ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: AppSizes.pagePadding,
                    itemCount: _samples.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSizes.itemGap),
                    itemBuilder: (context, i) {
                      final n = _samples[i];
                      return NoticeCard(
                        title: n.title,
                        body: n.body,
                        meta: n.meta,
                        icon: n.icon,
                        isRead: n.isRead,
                        isExpanded: _expandedId == n.id,
                        onTap: () => setState(
                          () => _expandedId = _expandedId == n.id ? null : n.id,
                        ),
                      );
                    },
                  ),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
