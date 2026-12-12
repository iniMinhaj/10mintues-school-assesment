import 'package:easy_localization/easy_localization.dart';

/// Short, localized time for a notice: "Just now", "5 min ago", "2 h ago",
/// "Yesterday", a weekday ("Mon"), or a date ("Dec 8").
String formatNoticeTime(
  DateTime publishedAt, {
  required String languageCode,
  DateTime? now,
}) {
  final current = now ?? DateTime.now();
  final time = publishedAt.toLocal();
  final diff = current.difference(time);

  if (diff.inMinutes < 1) return 'time.justNow'.tr();
  if (diff.inHours < 1) {
    return 'time.minutesAgo'.tr(
      args: [formatCount(diff.inMinutes, languageCode)],
    );
  }

  final today = DateTime(current.year, current.month, current.day);
  final day = DateTime(time.year, time.month, time.day);
  final daysAgo = today.difference(day).inDays;

  if (daysAgo == 0) {
    return 'time.hoursAgo'.tr(args: [formatCount(diff.inHours, languageCode)]);
  }
  if (daysAgo == 1) return 'time.yesterday'.tr();
  if (daysAgo < 7) return DateFormat.E(languageCode).format(time);
  return DateFormat.MMMd(languageCode).format(time);
}

/// Number in the current language's digits (e.g. 3 → ৩ in Bangla).
String formatCount(int value, String languageCode) {
  return NumberFormat.decimalPattern(languageCode).format(value);
}
