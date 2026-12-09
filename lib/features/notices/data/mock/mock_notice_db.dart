import 'dart:convert';

import 'package:flutter/services.dart';

class MockNoticeDb {
  List<Map<String, dynamic>> notices = [];
  final String _assetPath = "assets/notices.json";

  bool failNextLoad = false;
  bool failNextSave = false;

  Future<void> loadNotices() async {
    final rawJson = await rootBundle.loadString(_assetPath);
    final json = jsonDecode(rawJson);
    notices = List<Map<String, dynamic>>.from(json['notices']);
  }

  List<Map<String, dynamic>> getNotices({bool unreadOnly = false}) {
    if (unreadOnly) {
      return notices.where((notice) => notice['is_read'] == false).toList();
    }
    return notices;
  }

  void markRead(String id) {
    for (final notice in notices) {
      if (notice['id'] == id) {
        notice['is_read'] = true;
      }
    }
  }

  int markAllRead() {
    int count = 0;
    for (final notice in notices) {
      if (notice['is_read'] == false) {
        notice['is_read'] = true;
        count++;
      }
    }
    return count;
  }
}
