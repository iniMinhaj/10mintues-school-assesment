import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/domain/entity/notice_entity.dart';
import 'package:notice_board/features/notices/presentation/widgets/card/notice_card.dart';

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
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        spacing.md,
        spacing.xs,
        spacing.md,
        spacing.lg,
      ),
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
