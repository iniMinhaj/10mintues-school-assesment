import '../../../../core/error/failures.dart';

String failureMessageKey(Object? error) => switch (error) {
  NetworkFailure() => 'errors.network',
  ServerFailure() => 'errors.server',
  _ => 'errors.unknown',
};
