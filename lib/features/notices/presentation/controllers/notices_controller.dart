import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entity/notice_entity.dart';
import '../providers/notice_providers.dart';

part 'notices_controller.g.dart';

@riverpod
class NoticesController extends _$NoticesController {
  final Set<String> _savingIds = {};

  bool _isMarkingAll = false;

  static const _minLoadDuration = Duration(milliseconds: 600);

  @override
  Future<List<NoticeEntity>> build() async {
    final (result, _) = await (
      ref.read(getNoticesUseCaseProvider).call(),
      Future<void>.delayed(_minLoadDuration),
    ).wait;
    return result.fold((failure) => throw failure, (notices) => notices);
  }

  Future<Failure?> markAsRead(String id) async {
    if (state.hasError) return null;
    final notices = state.value;
    if (notices == null) return null;

    final isUnread = notices.any((notice) => notice.id == id && !notice.isRead);
    if (!isUnread || _savingIds.contains(id)) return null;

    _savingIds.add(id);
    _setRead({id}, isRead: true);

    final result = await ref.read(markAsReadUseCaseProvider).call(id);
    _savingIds.remove(id);
    if (!ref.mounted) return null;

    return result.fold((failure) {
      _setRead({id}, isRead: false);
      return failure;
    }, (_) => null);
  }

  Future<Failure?> markAllAsRead() async {
    if (state.hasError) return null;
    final notices = state.value;
    if (notices == null || _isMarkingAll) return null;

    final unreadIds = {
      for (final notice in notices)
        if (!notice.isRead) notice.id,
    };
    if (unreadIds.isEmpty) return null;

    _isMarkingAll = true;
    _setRead(unreadIds, isRead: true);

    final result = await ref.read(markAllAsReadUseCaseProvider).call();
    _isMarkingAll = false;
    if (!ref.mounted) return null;

    return result.fold((failure) {
      _setRead(unreadIds, isRead: false);
      return failure;
    }, (_) => null);
  }

  void _setRead(Set<String> ids, {required bool isRead}) {
    final notices = state.value;
    if (notices == null) return;

    state = AsyncData([
      for (final notice in notices)
        ids.contains(notice.id) ? notice.copyWith(isRead: isRead) : notice,
    ]);
  }
}
