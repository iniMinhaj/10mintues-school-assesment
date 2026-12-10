import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../repository/notice_repository.dart';

class MarkAsReadUseCase {
  final NoticeRepository noticeRepository;

  MarkAsReadUseCase({required this.noticeRepository});

  Future<Either<Failure, Unit>> call(String noticeId) async {
    return await noticeRepository.markAsRead(noticeId);
  }
}
