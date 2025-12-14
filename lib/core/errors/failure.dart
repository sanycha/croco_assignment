import 'package:equatable/equatable.dart';

/// Base failure type for domain/presentation error propagation.
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}
