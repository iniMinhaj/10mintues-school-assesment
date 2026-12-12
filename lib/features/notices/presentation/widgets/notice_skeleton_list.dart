import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';

/// Loading placeholders shaped like notice cards.
///
/// One controller drives a FadeTransition over the whole list, so the pulse
/// runs on the compositor without rebuilding the rows. The pulse stops when
/// the system asks for reduced motion.
class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  late final Animation<double> _opacity = Tween<double>(
    begin: 0.45,
    end: 1,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;

    return Semantics(
      label: 'notices.loading'.tr(),
      child: FadeTransition(
        opacity: _opacity,
        child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.all(spacing.md),
          itemCount: widget.itemCount,
          itemBuilder: (_, _) => Padding(
            padding: EdgeInsets.only(bottom: spacing.md),
            child: _SkeletonRow(color: color),
          ),
        ),
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radius = BorderRadius.circular(spacing.sm);

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: color, borderRadius: radius),
        ),
        SizedBox(width: spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 12,
                decoration: BoxDecoration(color: color, borderRadius: radius),
              ),
              SizedBox(height: spacing.sm),
              FractionallySizedBox(
                widthFactor: 0.5,
                child: Container(
                  height: 10,
                  decoration: BoxDecoration(color: color, borderRadius: radius),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
