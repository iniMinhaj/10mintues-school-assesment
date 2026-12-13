import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:notice_board/core/debug/debug_switches.dart';
import 'package:notice_board/core/theme/app_spacing.dart';

/// App bar entry point for the debug panel. Shows a badge with the number of
/// armed switches so it is obvious a failure is queued.
class DebugMenuButton extends StatelessWidget {
  const DebugMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    final switches = DebugSwitches.instance;
    final scheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: switches,
      builder: (context, _) {
        final armed = switches.armedCount;
        return IconButton(
          tooltip: context.tr('debug.menu'),
          onPressed: () => _showDebugSheet(context),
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
        );
      },
    );
  }

  void _showDebugSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => const _DebugSheet(),
    );
  }
}

class _DebugSheet extends StatelessWidget {
  const _DebugSheet();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;
    final switches = DebugSwitches.instance;

    return ListenableBuilder(
      listenable: switches,
      builder: (context, _) {
        final armed = switches.armedCount;
        return Padding(
          padding: EdgeInsets.fromLTRB(spacing.md, 0, spacing.md, spacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(spacing.sm),
                    decoration: BoxDecoration(
                      color: scheme.tertiaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.bug_report_outlined,
                      color: scheme.onTertiaryContainer,
                    ),
                  ),
                  SizedBox(width: spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.tr('debug.title'),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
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
              ),
              SizedBox(height: spacing.md),
              _DebugSwitchTile(
                icon: Icons.cloud_off_outlined,
                title: context.tr('debug.failNextLoad'),
                description: context.tr('debug.failNextLoadHint'),
                value: switches.failNextLoad,
                onChanged: (value) => switches.failNextLoad = value,
              ),
              SizedBox(height: spacing.sm),
              _DebugSwitchTile(
                icon: Icons.sync_problem_outlined,
                title: context.tr('debug.failNextSave'),
                description: context.tr('debug.failNextSaveHint'),
                value: switches.failNextSave,
                onChanged: (value) => switches.failNextSave = value,
              ),
              SizedBox(height: spacing.md),
              Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 16,
                    color: scheme.onSurfaceVariant,
                  ),
                  SizedBox(width: spacing.xs),
                  Expanded(
                    child: Text(
                      context.tr('debug.oneShotHint'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: spacing.md),
              OutlinedButton.icon(
                onPressed: armed > 0 ? switches.reset : null,
                icon: const Icon(Icons.restart_alt),
                label: Text(context.tr('debug.reset')),
                style: OutlinedButton.styleFrom(
                  foregroundColor: scheme.error,
                  side: BorderSide(
                    color: armed > 0
                        ? scheme.error
                        : scheme.onSurface.withValues(alpha: 0.12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: spacing.sm + 4),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DebugSwitchTile extends StatelessWidget {
  const _DebugSwitchTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: value
            ? scheme.errorContainer.withValues(alpha: 0.5)
            : scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: value
              ? scheme.error.withValues(alpha: 0.5)
              : scheme.outlineVariant,
        ),
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: EdgeInsets.symmetric(horizontal: spacing.md),
        secondary: Icon(
          icon,
          color: value ? scheme.error : scheme.onSurfaceVariant,
        ),
        title: Row(
          children: [
            Flexible(
              child: Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (value) ...[
              SizedBox(width: spacing.sm),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.sm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: scheme.error,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  context.tr('debug.armed'),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onError,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
        subtitle: Text(
          description,
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
