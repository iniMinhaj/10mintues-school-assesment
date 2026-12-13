import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/features/notices/domain/entity/notice_entity.dart';
import 'package:notice_board/features/notices/presentation/controllers/expanded_notice_controller.dart';
import 'package:notice_board/features/notices/presentation/controllers/notice_filter_controller.dart';
import 'package:notice_board/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice_board/features/notices/presentation/widgets/app_bar/notices_app_bar.dart';
import 'package:notice_board/features/notices/presentation/widgets/notices_body.dart';
import 'package:notice_board/features/notices/presentation/widgets/save_failed_snackbar.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesControllerProvider);
    final filter = ref.watch(noticeFilterControllerProvider);
    final expandedId = ref.watch(expandedNoticeProvider);
    final unreadCount =
        notices.value?.where((notice) => !notice.isRead).length ?? 0;

    return Scaffold(
      appBar: NoticesAppBar(
        unreadCount: unreadCount,
        onMarkAllRead: () => _markAllAsRead(context, ref),
      ),
      body: NoticesBody(
        notices: notices,
        filter: filter,
        expandedId: expandedId,
        onRefresh: () => _refresh(context, ref),
        onRetry: () => _reload(context, ref),
        onFilterChanged: ref
            .read(noticeFilterControllerProvider.notifier)
            .select,
        onNoticeTap: (notice) => _openNotice(context, ref, notice),
      ),
    );
  }

  /// Refetches from the server and drops local UI state (the expanded card
  /// and any save-failed snackbar), so the screen reflects the server's view
  /// and an old snackbar's Retry can't act on the list being replaced.
  void _reload(BuildContext context, WidgetRef ref) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ref.invalidate(expandedNoticeProvider);
    ref.invalidate(noticesControllerProvider);
  }

  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    try {
      _reload(context, ref);
      await ref.read(noticesControllerProvider.future);
    } catch (_) {}
  }

  void _openNotice(BuildContext context, WidgetRef ref, NoticeEntity notice) {
    ref.read(expandedNoticeProvider.notifier).toggle(notice.id);
    if (!notice.isRead) _markAsRead(context, ref, notice.id);
  }

  Future<void> _markAsRead(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    final failure = await ref
        .read(noticesControllerProvider.notifier)
        .markAsRead(id);
    if (failure == null || !context.mounted) return;

    // Roll back the optimistic open together with the read state.
    ref.read(expandedNoticeProvider.notifier).collapse(id);
    showSaveFailedSnackBar(
      context,
      messageKey: 'notices.saveFailed',
      // Redo the whole tap: reopen the card and save again.
      onRetry: () {
        ref.read(expandedNoticeProvider.notifier).expand(id);
        _markAsRead(context, ref, id);
      },
    );
  }

  Future<void> _markAllAsRead(BuildContext context, WidgetRef ref) async {
    final failure = await ref
        .read(noticesControllerProvider.notifier)
        .markAllAsRead();
    if (failure == null || !context.mounted) return;

    showSaveFailedSnackBar(
      context,
      messageKey: 'notices.markAllFailed',
      onRetry: () => _markAllAsRead(context, ref),
    );
  }
}
