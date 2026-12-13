import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';

import 'notice_skeleton_card.dart';

class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key});

  static const _approxCardHeight = 80.0;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return Semantics(
      label: context.tr('notices.loading'),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final count = (constraints.maxHeight / _approxCardHeight).ceil();

          return ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(spacing.md),
            itemCount: count,
            itemBuilder: (_, _) => Padding(
              padding: EdgeInsets.only(bottom: spacing.sm),
              child: const NoticeSkeletonCard(),
            ),
          );
        },
      ),
    );
  }
}
