import 'package:equatable/equatable.dart';

/// App-level error. It holds no user-facing text: the UI picks a
/// translated message from the failure type.
sealed class Failure extends Equatable {
  const Failure({this.statusCode, this.debugMessage, this.stackTrace});

  final int? statusCode;

  /// For logs only. Never shown to the user.
  final String? debugMessage;

  final StackTrace? stackTrace;

  @override
  List<Object?> get props => [statusCode];
}

/// Offline, timeouts, socket errors.
final class NetworkFailure extends Failure {
  const NetworkFailure({super.debugMessage, super.stackTrace});
}

/// The server was reached but failed (5xx, malformed response).
final class ServerFailure extends Failure {
  const ServerFailure({super.statusCode, super.debugMessage, super.stackTrace});
}

/// Anything else.
final class UnknownFailure extends Failure {
  const UnknownFailure({
    super.statusCode,
    super.debugMessage,
    super.stackTrace,
  });
}
