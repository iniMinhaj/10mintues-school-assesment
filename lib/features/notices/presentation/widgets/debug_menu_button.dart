import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/debug/debug_switches.dart';

enum _DebugAction { failNextLoad, failNextSave }

/// Debug builds only: makes the next load or save fail once, to show the
/// error state and the rollback. Hidden in release builds.
class DebugMenuButton extends StatelessWidget {
  const DebugMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) return const SizedBox.shrink();

    return PopupMenuButton<_DebugAction>(
      icon: const Icon(Icons.bug_report_outlined),
      tooltip: 'debug.menu'.tr(),
      onSelected: (action) {
        switch (action) {
          case _DebugAction.failNextLoad:
            DebugSwitches.failNextLoad = !DebugSwitches.failNextLoad;
          case _DebugAction.failNextSave:
            DebugSwitches.failNextSave = !DebugSwitches.failNextSave;
        }
      },
      // Built each time the menu opens, so the check marks are current.
      itemBuilder: (context) => [
        CheckedPopupMenuItem(
          value: _DebugAction.failNextLoad,
          checked: DebugSwitches.failNextLoad,
          child: Text('debug.failNextLoad'.tr()),
        ),
        CheckedPopupMenuItem(
          value: _DebugAction.failNextSave,
          checked: DebugSwitches.failNextSave,
          child: Text('debug.failNextSave'.tr()),
        ),
      ],
    );
  }
}
