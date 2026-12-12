import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/entity/notice_entity.dart';
import '../models/notice_category_ui.dart';
import '../utils/notice_formatters.dart';

/// One notice. Tapping it expands the full text in place.
///
/// Unread is shown with more than colour: bold title, a "New" label,
/// a tinted border and a screen-reader label. Read notices fade back
/// through softer colours (cheaper than an Opacity widget).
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

  static const _radius = 12.0;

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
        '${formatNoticeTime(notice.publishedAt, languageCode: languageCode)}'
        ' · ${notice.category.labelKey.tr()}';

    final titleColor = isUnread
        ? scheme.onSurface
        : scheme.onSurface.withValues(alpha: 0.55);
    final metaColor = isUnread
        ? scheme.onSurfaceVariant
        : scheme.onSurfaceVariant.withValues(alpha: 0.7);

    return Semantics(
      button: true,
      expanded: isExpanded,
      label: isUnread ? 'notices.unreadLabel'.tr() : null,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: isUnread ? scheme.surfaceContainerLow : scheme.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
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
                    _CategoryIcon(category: notice.category, faded: !isUnread),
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
                              color: titleColor,
                            ),
                          ),
                          SizedBox(height: spacing.xs),
                          Text(
                            meta,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: metaColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isUnread) ...[
                      SizedBox(width: spacing.sm),
                      Text(
                        'notices.new'.tr(),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ],
                ),
                // Animates only this card's height, so the list stays smooth.
                AnimatedSize(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: isExpanded
                      ? _ExpandedBody(body: body, link: notice.link)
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

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.category, required this.faded});

  final NoticeCategory category;
  final bool faded;

  static const size = 40.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final alpha = faded ? 0.5 : 1.0;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: scheme.primaryContainer.withValues(alpha: alpha),
        borderRadius: BorderRadius.circular(context.spacing.sm),
      ),
      child: Icon(
        category.icon,
        size: 22,
        color: scheme.primary.withValues(alpha: alpha),
      ),
    );
  }
}

class _ExpandedBody extends StatelessWidget {
  const _ExpandedBody({required this.body, required this.link});

  final String body;
  final String? link;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = context.spacing;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        // Lines the body up under the title, not under the icon.
        padding: EdgeInsets.only(
          top: spacing.md,
          left: _CategoryIcon.size + spacing.md,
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
                label: Text('notices.attachment'.tr()),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
