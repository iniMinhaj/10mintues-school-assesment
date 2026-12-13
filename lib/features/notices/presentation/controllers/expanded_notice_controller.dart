import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'expanded_notice_controller.g.dart';

@riverpod
class ExpandedNotice extends _$ExpandedNotice {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void expand(String id) => state = id;

  /// Collapses [id] only if it is still the expanded card.
  void collapse(String id) {
    if (state == id) state = null;
  }
}
