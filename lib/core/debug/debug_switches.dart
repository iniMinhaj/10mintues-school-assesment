/// Debug-only switches used to show the error state and the rollback.
///
/// The mock API reads them and turns each one off after one failure.
/// They live in core so both the data layer (mock API) and the UI
/// (debug menu) can use them without the UI importing the data layer.
abstract final class DebugSwitches {
  static bool failNextLoad = false;
  static bool failNextSave = false;
}
