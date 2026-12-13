import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';

import 'shimmer.dart';

class NoticeSkeletonCard extends StatelessWidget {
  const NoticeSkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(spacing.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Shimmer(
        child: Row(
          children: [
            const _Block(width: 40, height: 40),
            SizedBox(width: spacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Block(height: 14),
                  SizedBox(height: spacing.sm),
                  const FractionallySizedBox(
                    widthFactor: 0.45,
                    child: _Block(height: 10),
                  ),
                ],
              ),
            ),
            SizedBox(width: spacing.md),
            const _Block(width: 28, height: 10),
          ],
        ),
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({this.width = double.infinity, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(context.spacing.sm),
      ),
    );
  }
}
