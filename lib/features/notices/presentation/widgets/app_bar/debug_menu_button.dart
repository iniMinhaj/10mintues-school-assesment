import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/debug/debug_switches.dart';
import 'package:notice_board/core/theme/app_spacing.dart';

/// App bar entry point for the one-shot mock API failure switches. The bug
/// icon turns red with a badge while a failure is queued.
class DebugMenuButton extends StatelessWidget {
  const DebugMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;

    return ListenableBuilder(
      listenable: DebugSwitches.changes,
      builder: (context, _) {
        final armed = DebugSwitches.armedCount;
        return PopupMenuButton<ValueNotifier<bool>>(
          tooltip: context.tr('debug.menu'),
          position: PopupMenuPosition.under,
          offset: Offset(0, spacing.xs),
          constraints: const BoxConstraints(minWidth: 280, maxWidth: 320),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: scheme.surfaceContainerLow,
          onSelected: (notifier) => notifier.value = !notifier.value,
          icon: Badge(
            isLabelVisible: armed > 0,
            label: Text('$armed'),
            backgroundColor: scheme.error,
            textColor: scheme.onError,
            child: Icon(
              armed > 0 ? Icons.bug_report : Icons.bug_report_outlined,
              color: armed > 0 ? scheme.error : null,
            ),
          ),
          itemBuilder: (context) => [
            const PopupMenuItem(enabled: false, child: _DebugMenuHeader()),
            const PopupMenuDivider(),
            PopupMenuItem(
              value: DebugSwitches.failNextLoad,
              padding: EdgeInsets.symmetric(horizontal: spacing.sm),
              child: _DebugSwitchItem(
                icon: Icons.cloud_off_outlined,
                title: context.tr('debug.failNextLoad'),
                hint: context.tr('debug.failNextLoadHint'),
                value: DebugSwitches.failNextLoad.value,
              ),
            ),
            PopupMenuItem(
              value: DebugSwitches.failNextSave,
              padding: EdgeInsets.symmetric(horizontal: spacing.sm),
              child: _DebugSwitchItem(
                icon: Icons.sync_problem_outlined,
                title: context.tr('debug.failNextSave'),
                hint: context.tr('debug.failNextSaveHint'),
                value: DebugSwitches.failNextSave.value,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DebugMenuHeader extends StatelessWidget {
  const _DebugMenuHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(spacing.sm),
          decoration: BoxDecoration(
            color: scheme.tertiaryContainer,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.bug_report_outlined,
            size: 20,
            color: scheme.onTertiaryContainer,
          ),
        ),
        SizedBox(width: spacing.sm + spacing.xs),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.tr('debug.title'),
                style: theme.textTheme.titleSmall?.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                context.tr('debug.subtitle'),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DebugSwitchItem extends StatelessWidget {
  const _DebugSwitchItem({
    required this.icon,
    required this.title,
    required this.hint,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String hint;
  final bool value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(
        horizontal: spacing.sm,
        vertical: spacing.sm,
      ),
      decoration: BoxDecoration(
        color: value
            ? scheme.errorContainer.withValues(alpha: 0.6)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: value ? scheme.error : scheme.onSurfaceVariant),
          SizedBox(width: spacing.sm + spacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  hint,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: spacing.sm),
          // The whole row toggles the switch, so the Switch is display-only.
          IgnorePointer(
            child: Transform.scale(
              scale: 0.8,
              child: Switch(
                value: value,
                onChanged: (_) {},
                activeTrackColor: scheme.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
