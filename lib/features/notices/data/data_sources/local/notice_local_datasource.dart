import 'package:hive_ce/hive_ce.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/storage/hive_boxes.dart';

part 'notice_local_datasource.g.dart';

abstract class NoticeLocalDataSource {
  Set<String> getReadIds();
  Future<void> saveReadIds(Set<String> ids);
}

class NoticeLocalDataSourceImpl implements NoticeLocalDataSource {
  NoticeLocalDataSourceImpl(this.box);

  final Box<dynamic> box;

  static const _readIdsKey = 'read_ids';

  @override
  Set<String> getReadIds() {
    final ids = box.get(_readIdsKey);
    if (ids == null) return {};
    return Set<String>.from(ids);
  }

  @override
  Future<void> saveReadIds(Set<String> ids) {
    return box.put(_readIdsKey, ids);
  }
}

@Riverpod(keepAlive: true)
NoticeLocalDataSource noticeLocalDataSource(Ref ref) =>
    NoticeLocalDataSourceImpl(Hive.box(HiveBoxes.notices));
