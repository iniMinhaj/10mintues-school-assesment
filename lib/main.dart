import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'app.dart';
import 'core/network/dio_client.dart';
import 'core/storage/hive_boxes.dart';
import 'features/notices/data/mock/mock_notice_db.dart';
import 'features/notices/data/mock/mock_notice_interceptor.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox<dynamic>(HiveBoxes.notices);

  // Mock server: load the JSON once and answer the API through Dio.
  final mockDb = MockNoticeDb();
  await mockDb.loadNotices();
  DioClient.instance.interceptors.add(NoticesMockInterceptor(mockDb));

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const ProviderScope(child: App()),
    ),
  );
}
