import 'package:flutter/foundation.dart';

/// One-shot failure switches for the mock API. The interceptor turns a switch
/// off again after it has failed one request. They are notifiers so the app
/// bar can show when a failure is queued.
abstract final class DebugSwitches {
  static final ValueNotifier<bool> failNextLoad = ValueNotifier(false);
  static final ValueNotifier<bool> failNextSave = ValueNotifier(false);

  static final Listenable changes = Listenable.merge([
    failNextLoad,
    failNextSave,
  ]);

  static int get armedCount =>
      (failNextLoad.value ? 1 : 0) + (failNextSave.value ? 1 : 0);
}
