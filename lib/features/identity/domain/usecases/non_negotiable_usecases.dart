import 'package:uuid/uuid.dart';

import '../../../../core/error/result.dart';
import '../../../../core/events/domain_event_bus.dart';
import '../entities/identity_entities.dart';
import '../repositories/identity_repository.dart';

const _uuid = Uuid();

/// Named explicitly in the Clean Architecture Specification §7: "never
/// accepts a severity or judgment field -- enforces the logged, not judged
/// principle at the use-case boundary, not just by convention." The method
/// signature below has no such field, by construction.
class LogNonNegotiableViolation {
  const LogNonNegotiableViolation(this._repository, this._eventBus);

  final IdentityRepository _repository;
  final DomainEventBus _eventBus;

  Future<Result<NonNegotiableViolation>> call(String nonNegotiableId, {String note = ''}) async {
    final violation = NonNegotiableViolation(
      id: _uuid.v4(),
      nonNegotiableId: nonNegotiableId,
      timestamp: DateTime.now(),
      note: note,
    );

    final result = await _repository.logViolation(violation);

    // Published only after the write succeeds -- Clean Architecture Spec
    // §11: a failed write must never trigger a phantom downstream reaction.
    if (result.isSuccess) {
      _eventBus.publish(NonNegotiableViolatedEvent(nonNegotiableId));
    }

    return result;
  }
}

class CreateNonNegotiable {
  const CreateNonNegotiable(this._repository);

  final IdentityRepository _repository;

  Future<Result<NonNegotiable>> call({
    required String title,
    required String category,
    String description = '',
  }) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      return Result.failure(const ValidationFailure('Non-negotiable title cannot be empty.'));
    }
    final nonNegotiable = NonNegotiable(
      id: _uuid.v4(),
      title: trimmed,
      description: description,
      category: category,
      active: true,
      createdAt: DateTime.now(),
    );
    return _repository.createNonNegotiable(nonNegotiable);
  }
}
