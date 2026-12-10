import '../../../../core/error/failures.dart';
import '../entity/notice_entity.dart';
import '../repository/notice_repository.dart';

import 'package:fpdart/fpdart.dart';

class GetNoticeUseCase {
  final NoticeRepository noticeRepository;

  GetNoticeUseCase({required this.noticeRepository});

  Future<Either<Failure, List<NoticeEntity>>> call() async {
    return await noticeRepository.getNotices();
  }
}
