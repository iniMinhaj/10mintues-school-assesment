import '../../domain/entity/notice_entity.dart';

/// Filter chips shown above the list.
enum NoticeFilter {
  all('notices.filter.all'),
  unread('notices.filter.unread'),
  exams('notices.filter.exams'),
  classes('notices.filter.classes'),
  general('notices.filter.general');

  const NoticeFilter(this.labelKey);

  final String labelKey;

  bool matches(NoticeEntity notice) => switch (this) {
    NoticeFilter.all => true,
    NoticeFilter.unread => !notice.isRead,
    NoticeFilter.exams => notice.category == NoticeCategory.exams,
    NoticeFilter.classes => notice.category == NoticeCategory.classes,
    NoticeFilter.general => notice.category == NoticeCategory.general,
  };
}
