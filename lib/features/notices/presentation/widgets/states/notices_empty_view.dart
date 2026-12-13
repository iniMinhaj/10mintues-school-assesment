import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/features/notices/presentation/controllers/notice_filter.dart';

import 'notice_state_view.dart';

class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({
    super.key,
    required this.hasNotices,
    required this.filter,
  });

  final bool hasNotices;
  final NoticeFilter filter;

  @override
  Widget build(BuildContext context) {
    if (!hasNotices) {
      return NoticeStateView(
        icon: Icons.campaign_outlined,
        title: context.tr('notices.empty.title'),
        message: context.tr('notices.empty.subtitle'),
      );
    }
    if (filter == NoticeFilter.unread) {
      return NoticeStateView(
        icon: Icons.done_all_rounded,
        title: context.tr('notices.caughtUp.title'),
        message: context.tr('notices.caughtUp.subtitle'),
      );
    }
    return NoticeStateView(
      icon: Icons.inbox_outlined,
      title: context.tr('notices.emptyCategory.title'),
      message: context.tr('notices.emptyCategory.subtitle'),
    );
  }
}
