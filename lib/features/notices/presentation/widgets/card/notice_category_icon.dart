import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/domain/entity/notice_entity.dart';
import 'package:notice_board/features/notices/presentation/utils/notice_category_ui.dart';

class NoticeCategoryIcon extends StatelessWidget {
  const NoticeCategoryIcon({
    super.key,
    required this.category,
    this.faded = false,
  });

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
