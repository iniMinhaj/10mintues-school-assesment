import '../../../../core/error/failures.dart';

/// Translation key for a failure. The UI never shows raw errors.
String failureMessageKey(Object? error) => switch (error) {
  NetworkFailure() => 'errors.network',
  ServerFailure() => 'errors.server',
  _ => 'errors.unknown',
};
