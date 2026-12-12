import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/entity/notice_entity.dart';
import '../controllers/notices_controller.dart';
import '../models/notice_filter.dart';
import '../utils/failure_message.dart';
import '../utils/notice_formatters.dart';
import '../widgets/debug_menu_button.dart';
import '../widgets/language_toggle_button.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_list.dart';
import '../widgets/notice_skeleton_list.dart';
import '../widgets/notice_state_view.dart';

/// Route entry for the notices screen. Connects the controllers to the view.
///
/// Step 1: the list, pull to refresh and retry are connected. Filter, card
/// expand, mark as read and mark all read come in the next steps.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesControllerProvider);

    return NoticesView(
      notices: notices,
      filter: NoticeFilter.all,
      expandedId: null,
      onRefresh: () async {
        // A failed refresh is already in the state (error view), so the
        // spinner just needs to stop here.
        try {
          await ref.refresh(noticesControllerProvider.future);
        } catch (_) {}
      },
      onRetry: () => ref.invalidate(noticesControllerProvider),
      onFilterChanged: (_) {},
      onNoticeTap: (_) {},
      onMarkAllRead: () {},
    );
  }
}

/// The whole notices UI. It only draws what it is given and reports taps;
/// all state lives in the controller.
class NoticesView extends StatelessWidget {
  const NoticesView({
    super.key,
    required this.notices,
    required this.filter,
    required this.expandedId,
    required this.onRefresh,
    required this.onRetry,
    required this.onFilterChanged,
    required this.onNoticeTap,
    required this.onMarkAllRead,
  });

  /// All notices (unfiltered). The view applies [filter] itself.
  final AsyncValue<List<NoticeEntity>> notices;
  final NoticeFilter filter;
  final String? expandedId;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;
  final ValueChanged<NoticeFilter> onFilterChanged;
  final ValueChanged<NoticeEntity> onNoticeTap;
  final VoidCallback onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    final all = notices.value ?? const <NoticeEntity>[];
    // Counted from the list, so it drops as soon as a notice is marked read.
    final unreadCount = all.where((notice) => !notice.isRead).length;

    return Scaffold(
      appBar: AppBar(
        title: _TitleWithBadge(unreadCount: unreadCount),
        actions: [
          TextButton(
            onPressed: unreadCount > 0 ? onMarkAllRead : null,
            child: Text('notices.markAllRead'.tr()),
          ),
          const LanguageToggleButton(),
          const DebugMenuButton(),
        ],
      ),
      body: Column(
        children: [
          if (notices.hasValue)
            NoticeFilterBar(
              selected: filter,
              unreadCount: unreadCount,
              onSelected: onFilterChanged,
            ),
          Expanded(child: _buildBody(all)),
        ],
      ),
    );
  }

  Widget _buildBody(List<NoticeEntity> all) {
    if (!notices.hasValue) {
      if (notices.hasError) {
        return _RefreshableCenter(
          onRefresh: onRefresh,
          child: NoticeStateView(
            icon: Icons.warning_amber_rounded,
            isError: true,
            title: 'notices.error.title'.tr(),
            message: failureMessageKey(notices.error).tr(),
            actionLabel: 'common.retry'.tr(),
            onAction: onRetry,
          ),
        );
      }
      return const NoticeSkeletonList();
    }

    final visible = all.where(filter.matches).toList();

    if (visible.isEmpty) {
      return _RefreshableCenter(onRefresh: onRefresh, child: _emptyView(all));
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: NoticeList(
        notices: visible,
        expandedId: expandedId,
        onNoticeTap: onNoticeTap,
      ),
    );
  }

  Widget _emptyView(List<NoticeEntity> all) {
    if (all.isEmpty) {
      return NoticeStateView(
        icon: Icons.campaign_outlined,
        title: 'notices.empty.title'.tr(),
        message: 'notices.empty.subtitle'.tr(),
      );
    }
    if (filter == NoticeFilter.unread) {
      return NoticeStateView(
        icon: Icons.done_all_rounded,
        title: 'notices.caughtUp.title'.tr(),
        message: 'notices.caughtUp.subtitle'.tr(),
      );
    }
    return NoticeStateView(
      icon: Icons.inbox_outlined,
      title: 'notices.emptyCategory.title'.tr(),
      message: 'notices.emptyCategory.subtitle'.tr(),
    );
  }
}

class _TitleWithBadge extends StatelessWidget {
  const _TitleWithBadge({required this.unreadCount});

  final int unreadCount;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final languageCode = context.locale.languageCode;
    final count = formatCount(unreadCount, languageCode);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text('notices.title'.tr(), overflow: TextOverflow.ellipsis),
        ),
        if (unreadCount > 0) ...[
          SizedBox(width: context.spacing.sm),
          Semantics(
            label: 'notices.unreadCount'.tr(args: [count]),
            child: ExcludeSemantics(
              child: Badge(
                label: Text(count),
                backgroundColor: scheme.primary,
                textColor: scheme.onPrimary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Centers a state view but keeps pull to refresh working.
class _RefreshableCenter extends StatelessWidget {
  const _RefreshableCenter({required this.onRefresh, required this.child});

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
