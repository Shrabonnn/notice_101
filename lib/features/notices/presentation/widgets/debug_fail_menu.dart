import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/mock_api_interceptor.dart';
import '../../../../core/theme/theme_ext.dart';
import '../../../../core/utils/app_sizes.dart';
import '../viewmodels/notice_view_model.dart';

enum _DebugOption { failLoad, failSave, reset }

// Debug builds only. Lets you show the error / rollback / Retry flows,
// because the mock API never fails on its own.
class DebugFailMenu extends ConsumerWidget {
  const DebugFailMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = context.appColor;

    return PopupMenuButton<_DebugOption>(
      tooltip: 'debug.menu'.tr(),
      icon: Icon(Icons.bug_report_outlined, color: color.textSecondary),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
      ),
      onSelected: (option) => _onSelected(context, ref, option),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: _DebugOption.failLoad,
          child: _DebugRow(
            icon: Icons.cloud_off_outlined,
            title: 'debug.fail_next_load'.tr(),
            isOn: MockApiInterceptor.failNextLoad,
          ),
        ),
        PopupMenuItem(
          value: _DebugOption.failSave,
          child: _DebugRow(
            icon: Icons.sync_problem_outlined,
            title: 'debug.fail_next_save'.tr(),
            isOn: MockApiInterceptor.failNextSave,
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: _DebugOption.reset,
          child: _DebugRow(
            icon: Icons.restart_alt_rounded,
            title: 'debug.reset'.tr(),
            isDanger: true,
          ),
        ),
      ],
    );
  }

  void _onSelected(BuildContext context, WidgetRef ref, _DebugOption option) {
    switch (option) {
      case _DebugOption.failLoad:
        MockApiInterceptor.failNextLoad = !MockApiInterceptor.failNextLoad;
        _tell(
          context,
          MockApiInterceptor.failNextLoad ? 'debug.load_armed' : 'debug.off',
        );
      case _DebugOption.failSave:
        MockApiInterceptor.failNextSave = !MockApiInterceptor.failNextSave;
        _tell(
          context,
          MockApiInterceptor.failNextSave ? 'debug.save_armed' : 'debug.off',
        );
      case _DebugOption.reset:
        MockApiInterceptor.resetData();
        ref.read(noticeViewModelProvider.notifier).resetReadState();
    }
  }

  void _tell(BuildContext context, String key) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(key.tr())));
  }
}

// Icon + title. Toggles show a check on the right.
class _DebugRow extends StatelessWidget {
  const _DebugRow({
    required this.icon,
    required this.title,
    this.isOn,
    this.isDanger = false,
  });

  final IconData icon;
  final String title;
  final bool? isOn; // null = not a toggle
  final bool isDanger;

  @override
  Widget build(BuildContext context) {
    final color = context.appColor;
    final accent = isDanger ? color.error : color.primary;

    return Row(
      children: [
        Icon(icon, size: 20, color: accent),
        const SizedBox(width: AppSizes.itemGap),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: isDanger ? color.error : color.textPrimary,
              fontSize: AppSizes.label,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        if (isOn != null) ...[
          const SizedBox(width: AppSizes.smallPadding),
          Icon(
            isOn! ? Icons.check_circle_rounded : Icons.circle_outlined,
            size: 22,
            color: isOn! ? color.primary : color.line,
          ),
        ],
      ],
    );
  }
}
