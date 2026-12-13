import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice_filter.dart';

part 'notice_filter_controller.g.dart';

@riverpod
class NoticeFilterController extends _$NoticeFilterController {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) => state = filter;
}
