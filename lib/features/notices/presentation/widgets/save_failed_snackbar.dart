import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

void showSaveFailedSnackBar(
  BuildContext context, {
  required String messageKey,
  required VoidCallback onRetry,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(context.tr(messageKey)),
        behavior: SnackBarBehavior.floating,
        // A snackbar with an action persists by default; hide it after 2s.
        duration: const Duration(seconds: 2),
        persist: false,
        action: SnackBarAction(
          label: context.tr('common.retry'),
          onPressed: onRetry,
        ),
      ),
    );
}
