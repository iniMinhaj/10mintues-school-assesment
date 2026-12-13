import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/presentation/controllers/notice_filter.dart';
import 'package:notice_board/features/notices/presentation/utils/notice_formatters.dart';

import 'notice_filter_chip.dart';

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

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.fromLTRB(
        spacing.md,
        spacing.sm,
        spacing.md,
        spacing.md,
      ),
      child: Row(
        children: [
          for (final filter in NoticeFilter.values) ...[
            NoticeFilterChip(
              label: context.tr(filter.labelKey),
              selected: filter == selected,
              onTap: () => onSelected(filter),
              count: filter == NoticeFilter.unread && unreadCount > 0
                  ? formatCount(unreadCount, languageCode)
                  : null,
            ),
            if (filter != NoticeFilter.values.last) SizedBox(width: spacing.sm),
          ],
        ],
      ),
    );
  }
}
