import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isBangla = context.locale.languageCode == 'bn';

    return Tooltip(
      message: context.tr('language.tooltip'),
      child: TextButton(
        onPressed: () => context.setLocale(
          isBangla ? const Locale('en') : const Locale('bn'),
        ),
        child: Text(context.tr('language.switchTo')),
      ),
    );
  }
}
