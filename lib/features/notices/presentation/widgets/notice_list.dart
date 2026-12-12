import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/entity/notice_entity.dart';
import 'notice_card.dart';

/// Scrollable list of notices.
///
/// ListView.builder builds only the visible cards and already wraps each
/// one in a RepaintBoundary (addRepaintBoundaries: true by default), so an
/// expanding card repaints alone.
class NoticeList extends StatelessWidget {
  const NoticeList({
    super.key,
    required this.notices,
    required this.expandedId,
    required this.onNoticeTap,
  });

  final List<NoticeEntity> notices;
  final String? expandedId;
  final ValueChanged<NoticeEntity> onNoticeTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return ListView.builder(
      // Lets pull to refresh work even when the list is short.
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(spacing.md, spacing.xs, spacing.md, spacing.lg),
      itemCount: notices.length,
      itemBuilder: (context, index) {
        final notice = notices[index];
        return Padding(
          key: ValueKey(notice.id),
          padding: EdgeInsets.only(bottom: spacing.sm),
          child: NoticeCard(
            notice: notice,
            isExpanded: notice.id == expandedId,
            onTap: () => onNoticeTap(notice),
          ),
        );
      },
    );
  }
}
