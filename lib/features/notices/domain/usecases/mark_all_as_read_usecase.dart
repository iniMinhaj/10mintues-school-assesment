import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../repository/notice_repository.dart';

class MarkAllAsReadUsecase {
  final NoticeRepository noticeRepository;

  MarkAllAsReadUsecase({required this.noticeRepository});
  Future<Either<Failure, Unit>> call() async {
    return await noticeRepository.markAllAsRead();
  }
}
