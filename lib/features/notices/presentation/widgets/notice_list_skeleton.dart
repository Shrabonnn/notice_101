import 'package:flutter/material.dart';

import '../../../../core/theme/theme_ext.dart';
import '../../../../core/utils/app_sizes.dart';

/// Grey placeholder rows while notices load. A slow pulse, no extra package.
class NoticeListSkeleton extends StatefulWidget {
  const NoticeListSkeleton({super.key, this.itemCount = 15});

  final int itemCount;

  @override
  State<NoticeListSkeleton> createState() => _NoticeListSkeletonState();
}

class _NoticeListSkeletonState extends State<NoticeListSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    lowerBound: 0.45,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: ListView.separated(
        // Always scrollable so pull-to-refresh works here too.
        physics: const AlwaysScrollableScrollPhysics(),
        padding: AppSizes.pagePadding,
        itemCount: widget.itemCount,
        separatorBuilder: (_, _) => const SizedBox(height: AppSizes.itemGap),
        itemBuilder: (_, _) => const _SkeletonRow(),
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    final grey = context.appColor.skeleton;

    Widget bar(double widthFactor) => FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: AppSizes.skeletonBar,
        decoration: BoxDecoration(
          color: grey,
          borderRadius: BorderRadius.circular(AppSizes.skeletonRadius),
        ),
      ),
    );

    return Row(
      children: [
        Container(
          width: AppSizes.skeletonTile,
          height: AppSizes.skeletonTile,
          decoration: BoxDecoration(
            color: grey,
            borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          ),
        ),
        const SizedBox(width: AppSizes.cardPadding),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              bar(1),
              const SizedBox(height: AppSizes.smallPadding),
              bar(0.6),
            ],
          ),
        ),
      ],
    );
  }
}
