import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';

import 'debug_menu_button.dart';
import 'language_toggle_button.dart';
import 'unread_badge.dart';

class NoticesAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NoticesAppBar({
    super.key,
    required this.unreadCount,
    required this.onMarkAllRead,
  });

  final int unreadCount;
  final VoidCallback onMarkAllRead;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              context.tr('notices.title'),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (unreadCount > 0) ...[
            SizedBox(width: context.spacing.sm),
            UnreadBadge(count: unreadCount),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: unreadCount > 0 ? onMarkAllRead : null,
          child: Text(context.tr('notices.markAllRead')),
        ),
        const LanguageToggleButton(),
        const DebugMenuButton(),
      ],
    );
  }
}
