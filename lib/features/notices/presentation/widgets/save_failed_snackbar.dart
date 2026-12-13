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
        action: SnackBarAction(
          label: context.tr('common.retry'),
          onPressed: onRetry,
        ),
      ),
    );
}
