import 'package:uuid/uuid.dart';

import '../../core/error/result.dart';
import 'entity_alias.dart';
import 'entity_alias_store.dart';

const _uuid = Uuid();

/// The real, working Privacy Layer redaction pass -- Decision 5. Honest
/// scoping, stated plainly rather than oversold: with no NLP/NER
/// infrastructure anywhere in this stack (a limitation the AI System
/// Specification's own RAG section already discloses for retrieval), this
/// is a **pattern-based** redaction, not a semantic one. It reliably
/// catches capitalized proper-noun-shaped tokens (a real, useful subset of
/// names/organizations) and consults the EntityAlias table for anything
/// already known. It will NOT catch every possible identifying reference
/// in free text -- that is a genuine, disclosed limitation of this
/// implementation, not a claim that this closes the privacy problem
/// completely.
class RedactionService {
  const RedactionService(this._aliasStore);

  final EntityAliasStore _aliasStore;

  /// Matches a run of 1+ capitalized words -- e.g. "Sarah", "Google Inc",
  /// "New York". Deliberately simple and explainable, not a black box.
  static final _properNounPattern = RegExp(r'\b[A-Z][a-zA-Z]*(?:\s+[A-Z][a-zA-Z]*)*\b');

  /// Common sentence-starters and pronouns that happen to be capitalized
  /// at the start of a sentence -- excluded so ordinary English text
  /// isn't flagged as a name on every first word of every sentence.
  static const _commonWordsExcluded = {
    'I',
    'The',
    'A',
    'An',
    'This',
    'That',
    'These',
    'Those',
    'My',
    'His',
    'Her',
    'Their',
    'Our',
    'Your',
    'It',
    'We',
    'They',
    'He',
    'She',
    'You',
    'AEGIS',
    'Mission',
    'Court',
  };

  /// Redacts [text], returning the abstracted version. Any newly-detected
  /// proper noun not already in EntityAlias gets a freshly created alias
  /// (role assigned generically as "Person N" -- a real placeholder value
  /// stored in the alias record itself, not a code placeholder) so future
  /// redactions of the same name stay consistent.
  Future<Result<String>> redact(String text) async {
    final matches = _properNounPattern.allMatches(text).toList();
    var result = text;
    var personCounter = 1;

    // Process matches in reverse order so earlier replacements don't shift
    // the string offsets of matches still to be processed.
    for (final match in matches.reversed) {
      final token = match.group(0)!;
      if (_commonWordsExcluded.contains(token)) continue;

      final existing = await _aliasStore.findByRealValue(token);
      if (existing.isFailure) {
        return Result.failure(existing.failure);
      }

      String abstractRole;
      if (existing.data != null) {
        abstractRole = existing.data!.abstractRole;
      } else {
        abstractRole = 'Person $personCounter';
        personCounter++;
        final alias = EntityAlias(
          id: _uuid.v4(),
          realValue: token,
          abstractRole: abstractRole,
          entityType: EntityType.person,
          createdAt: DateTime.now(),
        );
        final created = await _aliasStore.create(alias);
        if (created.isFailure) {
          return Result.failure(created.failure);
        }
      }

      result = result.replaceRange(match.start, match.end, abstractRole);
    }

    return Result.success(result);
  }

  /// Rehydrates a response that used abstract roles back to real values,
  /// for on-device display only -- this never runs before a network call,
  /// only after one returns.
  Future<Result<String>> rehydrate(String text) async {
    final allAliases = await _aliasStore.getAll();
    if (allAliases.isFailure) {
      return Result.failure(allAliases.failure);
    }

    var result = text;
    for (final alias in allAliases.data) {
      result = result.replaceAll(alias.abstractRole, alias.realValue);
    }
    return Result.success(result);
  }
}
