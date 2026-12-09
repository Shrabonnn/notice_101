import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/theme_ext.dart';
import '../../../../core/utils/app_sizes.dart';

/// One reusable centred view: round icon, title, message, optional button.
/// Used for Empty, "All caught up" and Error.
class NoticeStateView extends StatelessWidget {
  const NoticeStateView.empty({super.key})
    : icon = Icons.campaign_outlined,
      titleKey = 'empty.title',
      messageKey = 'empty.message',
      isError = false,
      onRetry = null;

  const NoticeStateView.caughtUp({super.key})
    : icon = Icons.done_all_rounded,
      titleKey = 'empty.caught_up_title',
      messageKey = 'empty.caught_up_message',
      isError = false,
      onRetry = null;

  /// Friendly text + Retry. Never shows the raw error.
  const NoticeStateView.error({super.key, required this.onRetry})
    : icon = Icons.warning_amber_rounded,
      titleKey = 'error.title',
      messageKey = 'error.message',
      isError = true;

  final IconData icon;
  final String titleKey;
  final String messageKey;
  final bool isError;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final color = context.appColor;

    // LayoutBuilder + scroll view: stays centred AND can be pulled to refresh.
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.sectionGap),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: AppSizes.stateCircle,
                    height: AppSizes.stateCircle,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isError
                          ? color.errorBackground
                          : color.primarySoft,
                    ),
                    child: Icon(
                      icon,
                      size: AppSizes.iconLarge,
                      color: isError ? color.textSecondary : color.primary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.sectionGap),
                  Text(
                    titleKey.tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: color.textPrimary,
                      fontSize: AppSizes.emptyTitle,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSizes.smallPadding),
                  Text(
                    messageKey.tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: color.textSecondary,
                      fontSize: AppSizes.body,
                    ),
                  ),
                  if (onRetry != null) ...[
                    const SizedBox(height: AppSizes.cardPadding),
                    FilledButton(
                      onPressed: onRetry,
                      child: Text('error.retry'.tr()),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
