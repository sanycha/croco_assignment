import 'package:crocobet/core/errors/failure.dart';
import 'package:either_dart/either.dart';

/// Future that resolves to either a [Failure] or a value of type [T].
typedef ResultFuture<T> = Future<Either<Failure, T>>;
/// Convenience alias for a void result wrapped in [Either].
typedef ResultVoid = ResultFuture<void>;
/// Plain future that returns void.
typedef ResultFutureVoid = Future<void>;
