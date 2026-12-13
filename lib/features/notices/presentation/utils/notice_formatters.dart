import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

String formatNoticeTime(
  BuildContext context,
  DateTime publishedAt, {
  DateTime? now,
}) {
  final languageCode = context.locale.languageCode;
  final current = now ?? DateTime.now();
  final time = publishedAt.toLocal();
  final diff = current.difference(time);

  if (diff.inMinutes < 1) return context.tr('time.justNow');
  if (diff.inHours < 1) {
    return context.tr(
      'time.minutesAgo',
      args: [formatCount(diff.inMinutes, languageCode)],
    );
  }

  final today = DateTime(current.year, current.month, current.day);
  final day = DateTime(time.year, time.month, time.day);
  final daysAgo = today.difference(day).inDays;

  if (daysAgo == 0) {
    return context.tr(
      'time.hoursAgo',
      args: [formatCount(diff.inHours, languageCode)],
    );
  }
  if (daysAgo == 1) return context.tr('time.yesterday');
  if (daysAgo < 7) return DateFormat.E(languageCode).format(time);
  return DateFormat.MMMd(languageCode).format(time);
}

String formatCount(int value, String languageCode) {
  return NumberFormat.decimalPattern(languageCode).format(value);
}
