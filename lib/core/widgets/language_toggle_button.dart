import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Switches English <-> Bangla. easy_localization saves the choice,
/// so it survives an app restart.
class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isBangla = context.locale.languageCode == 'bn';
    return TextButton(
      onPressed: () =>
          context.setLocale(isBangla ? const Locale('en') : const Locale('bn')),
      child: Tooltip(
        message: 'notices.change_language_tooltip'.tr(),
        child: Text('notices.change_language'.tr()),
      ),
    );
  }
}
