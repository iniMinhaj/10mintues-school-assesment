import 'package:flutter/material.dart';

/// Brand palette from the brief. Only the theme reads these;
/// widgets use Theme.of(context).colorScheme instead.
abstract final class AppColors {
  static const primary = Color(0xFF0891B2);
  static const primaryTint = Color(0xFFE6F6FA);
  static const ink = Color(0xFF0F2530);
  static const danger = Color(0xFFE5484D);
  static const white = Color(0xFFFFFFFF);
}
