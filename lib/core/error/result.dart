/// Core Result type used across every repository and use case in AEGIS.
///
/// Every repository method returns `Result<T>` instead of throwing. Callers
/// must explicitly handle both branches via [when], [isSuccess]/[data], or
/// [isFailure]/[failure]. Nothing in the data layer is allowed to let a raw
/// exception escape past a repository implementation.
library core.error.result;

/// Base type for anything that can go wrong in AEGIS. Every concrete
/// failure below maps to one recognizable, named cause rather than a
/// generic "something went wrong" string, so callers (and the AI System's
/// AIServiceFailure/NetworkFailure split) can react differently per cause.
sealed class Failure {
  const Failure(this.message);

  final String message;
}

/// A read/write to Isar or Hive failed (corruption, disk full, unexpected
/// shape mismatch that slipped past a mapper).
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// No connectivity at all when a network call was attempted.
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// The network was reachable but the AI provider itself errored, rate
/// limited, or returned something the client couldn't parse. Kept distinct
/// from [NetworkFailure] per the AI System Specification.
class AIServiceFailure extends Failure {
  const AIServiceFailure(super.message);
}

/// A native platform channel (UsageStatsManager, permissions) failed or
/// returned an unexpected shape.
class NativeChannelFailure extends Failure {
  const NativeChannelFailure(super.message);
}

/// Caller passed data that fails a domain-level invariant (e.g. an empty
/// Mission title, a NonNegotiable with no category).
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// A record that a caller expected to exist (by id) does not.
class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

/// A minimal, dependency-free Result type (no external package needed).
/// Exactly one of [_data] / [_failure] is ever set.
final class Result<T> {
  const Result._({T? data, Failure? failure})
      : _data = data,
        _failure = failure;

  factory Result.success(T data) => Result._(data: data);

  factory Result.failure(Failure failure) => Result._(failure: failure);

  final T? _data;
  final Failure? _failure;

  bool get isSuccess => _failure == null;

  bool get isFailure => _failure != null;

  /// Unsafe accessor — only call after checking [isSuccess], or prefer
  /// [when] to avoid a runtime error entirely.
  T get data {
    if (_failure != null) {
      throw StateError('Result.data accessed on a failure: ${_failure.message}');
    }
    return _data as T;
  }

  Failure get failure {
    if (_failure == null) {
      throw StateError('Result.failure accessed on a success');
    }
    return _failure;
  }

  /// Exhaustive handling of both branches — the preferred way to consume
  /// a Result anywhere in the presentation or domain layer.
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) {
    if (_failure != null) {
      return failure(_failure);
    }
    return success(_data as T);
  }

  /// Transforms a successful value, passing failures through unchanged.
  Result<R> map<R>(R Function(T data) transform) {
    if (_failure != null) {
      return Result.failure(_failure);
    }
    return Result.success(transform(_data as T));
  }
}
