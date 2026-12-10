import '../../domain/entity/notice_entity.dart';
import '../model/notice_model.dart';

extension NoticeModelMapper on NoticeModel {
  NoticeEntity toEntity() => NoticeEntity(
    id: id,
    category: _categoryFrom(category),
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: publishedAt,
    isRead: isRead,
    link: link,
  );
}

extension NoticeModelListMapper on List<NoticeModel> {
  List<NoticeEntity> toEntities() => map((m) => m.toEntity()).toList();
}

/// Unknown categories fall back to `general` instead of crashing the list.
NoticeCategory _categoryFrom(String value) =>
    NoticeCategory.values.asNameMap()[value] ?? NoticeCategory.general;
