import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Switches between English and Bangla. The label shows the other language.
class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isBangla = context.locale.languageCode == 'bn';

    return Tooltip(
      message: 'language.tooltip'.tr(),
      child: TextButton(
        onPressed: () => context.setLocale(
          isBangla ? const Locale('en') : const Locale('bn'),
        ),
        child: Text('language.switchTo'.tr()),
      ),
    );
  }
}
