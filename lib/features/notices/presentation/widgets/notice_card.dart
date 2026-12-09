import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/theme_ext.dart';
import '../../../../core/utils/app_sizes.dart';

/// One notice. "Dumb" widget: only draws what it gets and reports the tap.
/// Unread vs read is shown 3 ways, not by colour alone:
/// "New" label, bold title, and read cards fade back.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.title,
    required this.body,
    required this.meta,
    required this.icon,
    required this.isRead,
    required this.isExpanded,
    required this.onTap,
  });

  final String title;
  final String body;
  final String meta; // "2 h ago · Exams"
  final IconData icon;
  final bool isRead;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.appColor;

    return Semantics(
      button: true,
      expanded: isExpanded,
      label: isRead ? null : 'notices.new_label'.tr(),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: isRead && !isExpanded ? 0.55 : 1, // read = fade back
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.cardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _IconTile(icon: icon),
                      const SizedBox(width: AppSizes.cardPadding),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                color: color.textPrimary,
                                fontSize: AppSizes.cardTitle,
                                fontWeight: isRead
                                    ? FontWeight.w500
                                    : FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: AppSizes.tinyGap),
                            Text(
                              meta,
                              style: TextStyle(
                                color: color.textSecondary,
                                fontSize: AppSizes.meta,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!isRead) ...[
                        const SizedBox(width: AppSizes.smallPadding),
                        Text(
                          'notices.new_label'.tr(),
                          style: TextStyle(
                            color: color.primary,
                            fontSize: AppSizes.label,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ],
                  ),
                  // Expand in place: full text slides open under the row.
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOut,
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? Padding(
                            padding: const EdgeInsets.only(
                              top: AppSizes.itemGap,
                            ),
                            child: Text(
                              body,
                              style: TextStyle(
                                color: color.textPrimary,
                                fontSize: AppSizes.body,
                                height: 1.4,
                              ),
                            ),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.iconTile,
      height: AppSizes.iconTile,
      decoration: BoxDecoration(
        color: context.appColor.primarySoft,
        borderRadius: BorderRadius.circular(AppSizes.tileRadius),
      ),
      child: Icon(icon, size: AppSizes.icon, color: context.appColor.primary),
    );
  }
}
