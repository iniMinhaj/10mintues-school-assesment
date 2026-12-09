import '../../../../core/error/failures.dart';
import '../entity/notice_entity.dart';

import 'package:fpdart/fpdart.dart';

abstract class NoticeRepository {
  Future<Either<Failure, List<NoticeEntity>>> getNotices();
  Future<Either<Failure, Unit>> markAsRead(String noticeId);
  Future<Either<Failure, Unit>> markAllAsRead();
}
