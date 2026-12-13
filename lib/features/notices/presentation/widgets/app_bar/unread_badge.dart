import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/features/notices/presentation/utils/notice_formatters.dart';

class UnreadBadge extends StatelessWidget {
  const UnreadBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final label = formatCount(count, context.locale.languageCode);

    return Semantics(
      label: context.tr('notices.unreadCount', args: [label]),
      child: ExcludeSemantics(
        child: Badge(
          label: Text(label),
          backgroundColor: scheme.primary,
          textColor: scheme.onPrimary,
        ),
      ),
    );
  }
}
