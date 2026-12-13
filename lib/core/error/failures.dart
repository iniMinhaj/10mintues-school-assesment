import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const Failure({this.statusCode, this.debugMessage, this.stackTrace});

  final int? statusCode;

  final String? debugMessage;

  final StackTrace? stackTrace;

  @override
  List<Object?> get props => [statusCode];
}

final class NetworkFailure extends Failure {
  const NetworkFailure({super.debugMessage, super.stackTrace});
}

final class ServerFailure extends Failure {
  const ServerFailure({super.statusCode, super.debugMessage, super.stackTrace});
}

final class UnknownFailure extends Failure {
  const UnknownFailure({
    super.statusCode,
    super.debugMessage,
    super.stackTrace,
  });
}
