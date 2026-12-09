import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/theme_ext.dart';
import '../../../../core/utils/app_sizes.dart';
import '../models/notice_filter.dart';

/// All / Unread / Exams / Classes / General.
/// The Unread chip carries a red badge with the unread count.
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.selected,
    required this.unreadCount,
    required this.onSelected,
  });

  final NoticeFilter selected;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final color = context.appColor;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
      child: Wrap(
        spacing: AppSizes.smallPadding,
        runSpacing: AppSizes.smallPadding,
        children: [
          for (final filter in NoticeFilter.values)
            ChoiceChip(
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(filter.labelKey.tr()),
                  if (filter == NoticeFilter.unread && unreadCount > 0) ...[
                    const SizedBox(width: AppSizes.tinyGap),
                    Semantics(
                      label: 'notices.unread_badge_semantics'.tr(
                        args: ['$unreadCount'],
                      ),
                      child: Badge.count(count: unreadCount),
                    ),
                  ],
                ],
              ),
              selected: filter == selected,
              onSelected: (_) => onSelected(filter),
              labelStyle: TextStyle(
                fontSize: AppSizes.label,
                fontWeight: FontWeight.w500,
                color: filter == selected
                    ? color.onPrimary
                    : color.textSecondary,
              ),
              side: BorderSide(
                color: filter == selected ? color.primary : color.textSecondary,
              ),
            ),
        ],
      ),
    );
  }
}
