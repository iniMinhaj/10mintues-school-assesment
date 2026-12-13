import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/features/notices/domain/entity/notice_entity.dart';
import 'package:notice_board/features/notices/presentation/controllers/notice_filter.dart';
import 'package:notice_board/features/notices/presentation/utils/failure_message.dart';

import 'list/notice_filter_bar.dart';
import 'list/notice_list.dart';
import 'states/notice_skeleton_list.dart';
import 'states/notice_state_view.dart';
import 'states/notices_empty_view.dart';
import 'states/refreshable_center.dart';

class NoticesBody extends StatelessWidget {
  const NoticesBody({
    super.key,
    required this.notices,
    required this.filter,
    required this.expandedId,
    required this.onRefresh,
    required this.onRetry,
    required this.onFilterChanged,
    required this.onNoticeTap,
  });

  final AsyncValue<List<NoticeEntity>> notices;
  final NoticeFilter filter;
  final String? expandedId;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;
  final ValueChanged<NoticeFilter> onFilterChanged;
  final ValueChanged<NoticeEntity> onNoticeTap;

  @override
  Widget build(BuildContext context) {
    final all = notices.value;

    if (notices.hasError) {
      if (notices.isLoading) return const NoticeSkeletonList();
      return RefreshableCenter(
        onRefresh: onRefresh,
        child: NoticeStateView(
          icon: Icons.warning_amber_rounded,
          isError: true,
          title: context.tr('notices.error.title'),
          message: context.tr(failureMessageKey(notices.error)),
          actionLabel: context.tr('common.retry'),
          onAction: onRetry,
        ),
      );
    }

    if (all == null) return const NoticeSkeletonList();

    final unreadCount = all.where((notice) => !notice.isRead).length;
    final visible = all
        .where((notice) => filter.matches(notice) || notice.id == expandedId)
        .toList();

    return Column(
      children: [
        NoticeFilterBar(
          selected: filter,
          unreadCount: unreadCount,
          onSelected: onFilterChanged,
        ),
        Expanded(
          child: visible.isEmpty
              ? RefreshableCenter(
                  onRefresh: onRefresh,
                  child: NoticesEmptyView(
                    hasNotices: all.isNotEmpty,
                    filter: filter,
                  ),
                )
              : RefreshIndicator(
                  onRefresh: onRefresh,
                  child: NoticeList(
                    notices: visible,
                    expandedId: expandedId,
                    onNoticeTap: onNoticeTap,
                  ),
                ),
        ),
      ],
    );
  }
}
