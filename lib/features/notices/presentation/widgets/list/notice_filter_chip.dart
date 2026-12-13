import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';

class NoticeFilterChip extends StatelessWidget {
  const NoticeFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;

    final labelColor = selected ? scheme.onPrimary : scheme.onSurfaceVariant;

    return ChoiceChip(
      selected: selected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      shape: const StadiumBorder(),
      side: BorderSide(
        color: selected ? scheme.primary : scheme.outlineVariant,
      ),
      backgroundColor: scheme.surface,
      selectedColor: scheme.primary,
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      labelPadding: EdgeInsets.symmetric(horizontal: spacing.xs),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: labelColor,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          if (count != null) ...[
            SizedBox(width: spacing.xs),
            Container(
              padding: EdgeInsets.symmetric(horizontal: spacing.xs + 2),
              decoration: BoxDecoration(
                color: selected ? scheme.onPrimary : scheme.primary,
                borderRadius: BorderRadius.circular(spacing.sm),
              ),
              child: Text(
                count!,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: selected ? scheme.primary : scheme.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
