import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repository/notice_repo_impl.dart';
import '../../domain/usecases/get_notice_usecase.dart';
import '../../domain/usecases/mark_all_as_read_usecase.dart';
import '../../domain/usecases/mark_as_read_usecase.dart';

part 'notice_providers.g.dart';

@riverpod
GetNoticeUseCase getNoticesUseCase(Ref ref) =>
    GetNoticeUseCase(noticeRepository: ref.watch(noticeRepositoryProvider));

@riverpod
MarkAsReadUseCase markAsReadUseCase(Ref ref) =>
    MarkAsReadUseCase(noticeRepository: ref.watch(noticeRepositoryProvider));

@riverpod
MarkAllAsReadUsecase markAllAsReadUseCase(Ref ref) =>
    MarkAllAsReadUsecase(noticeRepository: ref.watch(noticeRepositoryProvider));
