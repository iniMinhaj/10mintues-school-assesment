import 'package:flutter/material.dart';
import 'package:notice_board/features/notices/domain/entity/notice_entity.dart';

extension NoticeCategoryUi on NoticeCategory {
  IconData get icon => switch (this) {
    NoticeCategory.classes => Icons.videocam_outlined,
    NoticeCategory.exams => Icons.campaign_outlined,
    NoticeCategory.general => Icons.description_outlined,
  };

  String get labelKey => 'notices.category.$name';
}
