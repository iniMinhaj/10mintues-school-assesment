import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Shows the kind rollback message with a Retry action.
/// [messageKey] is 'notices.saveFailed' or 'notices.markAllFailed'.
void showSaveFailedSnackBar(
  BuildContext context, {
  required String messageKey,
  required VoidCallback onRetry,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(messageKey.tr()),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(label: 'common.retry'.tr(), onPressed: onRetry),
      ),
    );
}
