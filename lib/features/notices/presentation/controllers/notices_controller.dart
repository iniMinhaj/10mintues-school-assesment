import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entity/notice_entity.dart';
import '../providers/notice_providers.dart';

part 'notices_controller.g.dart';

@riverpod
class NoticesController extends _$NoticesController {
  @override
  Future<List<NoticeEntity>> build() async {
    final result = await ref.read(getNoticesUseCaseProvider).call();
    return result.fold((failure) => throw failure, (notices) => notices);
  }
}
