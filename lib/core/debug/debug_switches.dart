import 'package:flutter/foundation.dart';

/// Failure switches for the mock API.
///
/// A switch stays on, failing every matching request, until the user turns
/// it off (or taps reset). Listeners are notified on every change, so the
/// debug panel and app bar indicator stay in sync.
class DebugSwitches extends ChangeNotifier {
  DebugSwitches._();

  static final DebugSwitches instance = DebugSwitches._();

  bool _failNextLoad = false;
  bool _failNextSave = false;

  bool get failNextLoad => _failNextLoad;
  set failNextLoad(bool value) {
    if (_failNextLoad == value) return;
    _failNextLoad = value;
    notifyListeners();
  }

  bool get failNextSave => _failNextSave;
  set failNextSave(bool value) {
    if (_failNextSave == value) return;
    _failNextSave = value;
    notifyListeners();
  }

  int get armedCount => (_failNextLoad ? 1 : 0) + (_failNextSave ? 1 : 0);

  void reset() {
    if (armedCount == 0) return;
    _failNextLoad = false;
    _failNextSave = false;
    notifyListeners();
  }
}
