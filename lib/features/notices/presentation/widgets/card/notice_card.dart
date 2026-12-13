import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/domain/entity/notice_entity.dart';
import 'package:notice_board/features/notices/presentation/utils/notice_category_ui.dart';
import 'package:notice_board/features/notices/presentation/utils/notice_formatters.dart';

import 'notice_category_icon.dart';
import 'notice_expanded_body.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final NoticeEntity notice;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;
    final languageCode = context.locale.languageCode;
    final isBangla = languageCode == 'bn';
    final isUnread = !notice.isRead;

    final title = isBangla ? notice.titleBn : notice.titleEn;
    final body = isBangla ? notice.bodyBn : notice.bodyEn;
    final meta =
        '${formatNoticeTime(context, notice.publishedAt)}'
        ' · ${context.tr(notice.category.labelKey)}';

    return Semantics(
      button: true,
      expanded: isExpanded,
      label: isUnread ? context.tr('notices.unreadLabel') : null,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: isUnread ? scheme.surfaceContainerLow : scheme.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isUnread
                ? scheme.primary.withValues(alpha: 0.4)
                : scheme.outlineVariant,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NoticeCategoryIcon(
                      category: notice.category,
                      faded: !isUnread,
                    ),
                    SizedBox(width: spacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: isUnread
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isUnread
                                  ? scheme.onSurface
                                  : scheme.onSurface.withValues(alpha: 0.55),
                            ),
                          ),
                          SizedBox(height: spacing.xs),
                          Text(
                            meta,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isUnread
                                  ? scheme.onSurfaceVariant
                                  : scheme.onSurfaceVariant.withValues(
                                      alpha: 0.7,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isUnread) ...[
                      SizedBox(width: spacing.sm),
                      Text(
                        context.tr('notices.new'),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: isExpanded
                      ? NoticeExpandedBody(body: body, link: notice.link)
                      : const SizedBox(width: double.infinity),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
