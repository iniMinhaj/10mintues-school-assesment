import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_entity.freezed.dart';

enum NoticeCategory { classes, exams, general }

@freezed
abstract class NoticeEntity with _$NoticeEntity {
  const factory NoticeEntity({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,

    /// Optional attachment link (bonus: attachment chip).
    String? link,
  }) = _NoticeEntity;
}
