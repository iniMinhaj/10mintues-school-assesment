import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../models/notice_filter.dart';
import '../utils/notice_formatters.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.selected,
    required this.unreadCount,
    required this.onSelected,
  });

  final NoticeFilter selected;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final languageCode = context.locale.languageCode;

    return Padding(
      padding: EdgeInsets.fromLTRB(spacing.md, spacing.sm, spacing.md, spacing.sm),
      child: Wrap(
        spacing: spacing.sm,
        runSpacing: spacing.sm,
        children: [
          for (final filter in NoticeFilter.values)
            ChoiceChip(
              label: Text(
                filter == NoticeFilter.unread && unreadCount > 0
                    ? '${filter.labelKey.tr()} · '
                          '${formatCount(unreadCount, languageCode)}'
                    : filter.labelKey.tr(),
              ),
              selected: filter == selected,
              showCheckmark: false,
              onSelected: (_) => onSelected(filter),
            ),
        ],
      ),
    );
  }
}
