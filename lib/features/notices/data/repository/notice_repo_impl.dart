import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:notice_board/core/error/failures.dart';
import 'package:notice_board/features/notices/data/mapper/notice_mapper.dart';
import 'package:notice_board/features/notices/domain/entity/notice_entity.dart';

import '../../../../core/error/error_handler.dart';
import '../../domain/repository/notice_repository.dart';
import '../data_sources/local/notice_local_datasource.dart';
import '../data_sources/remote/notice_datasource.dart';

part 'notice_repo_impl.g.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this.remoteDataSource, this.localDataSource);

  final NoticeDataSource remoteDataSource;
  final NoticeLocalDataSource localDataSource;

  List<String> _loadedIds = [];

  @override
  Future<Either<Failure, List<NoticeEntity>>> getNotices() async {
    try {
      final models = await remoteDataSource.getNotices();
      final readIds = localDataSource.getReadIds();

      final notices = models.toEntities().map((notice) {
        return notice.copyWith(
          isRead: notice.isRead || readIds.contains(notice.id),
        );
      }).toList();

      _loadedIds = notices.map((notice) => notice.id).toList();
      return Right(notices);
    } catch (e, st) {
      return Left(ErrorHandler.handle(e, st));
    }
  }

  @override
  Future<Either<Failure, Unit>> markAsRead(String noticeId) async {
    try {
      await remoteDataSource.markAsRead(noticeId: noticeId);
      await _saveAsRead([noticeId]);
      return const Right(unit);
    } catch (e, st) {
      return Left(ErrorHandler.handle(e, st));
    }
  }

  @override
  Future<Either<Failure, Unit>> markAllAsRead() async {
    try {
      await remoteDataSource.markAllAsRead();
      await _saveAsRead(_loadedIds);
      return const Right(unit);
    } catch (e, st) {
      return Left(ErrorHandler.handle(e, st));
    }
  }

  Future<void> _saveAsRead(List<String> ids) async {
    final readIds = localDataSource.getReadIds();
    readIds.addAll(ids);
    await localDataSource.saveReadIds(readIds);
  }
}

/// Typed as the domain contract, so users only see NoticeRepository.
/// keepAlive: the repository remembers the last loaded ids.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => NoticeRepositoryImpl(
  ref.watch(noticeRemoteDataSourceProvider),
  ref.watch(noticeLocalDataSourceProvider),
);
