import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';

import 'notice_category_icon.dart';

class NoticeExpandedBody extends StatelessWidget {
  const NoticeExpandedBody({super.key, required this.body, this.link});

  final String body;
  final String? link;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = context.spacing;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.only(
          top: spacing.md,
          left: NoticeCategoryIcon.size + spacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface,
                height: 1.4,
              ),
            ),
            if (link != null) ...[
              SizedBox(height: spacing.sm),
              Chip(
                avatar: const Icon(Icons.attach_file, size: 18),
                label: Text(context.tr('notices.attachment')),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
