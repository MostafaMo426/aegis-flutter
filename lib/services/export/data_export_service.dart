import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../core/error/result.dart';
import '../../features/court/domain/repositories/court_repository.dart';
import '../../features/identity/domain/repositories/identity_repository.dart';
import '../../features/mission/domain/repositories/mission_repository.dart';

/// Real, working manual export -- Security Specification §4's unencrypted-
/// export path. Per the Smallest Possible MVP specification's cut, this is
/// the one Settings capability kept: a way to get your own data out, with
/// no cloud sync and no scheduled backup yet. The warning this method's
/// caller must show before invoking it (per Security Spec §4) is the
/// screen's responsibility -- this service performs the export itself
/// once the user has already confirmed.
class DataExportService {
  const DataExportService({
    required MissionRepository missionRepository,
    required CourtRepository courtRepository,
    required IdentityRepository identityRepository,
  })  : _missionRepository = missionRepository,
        _courtRepository = courtRepository,
        _identityRepository = identityRepository;

  final MissionRepository _missionRepository;
  final CourtRepository _courtRepository;
  final IdentityRepository _identityRepository;

  /// Builds the full export payload and writes it to a real file in the
  /// app's documents directory, returning the file path on success.
  Future<Result<String>> exportToJsonFile() async {
    final missionsResult = await _missionRepository.getAll();
    if (missionsResult.isFailure) {
      return Result.failure(missionsResult.failure);
    }

    final courtCasesResult = await _courtRepository.getAllCases();
    if (courtCasesResult.isFailure) {
      return Result.failure(courtCasesResult.failure);
    }

    final nonNegotiablesResult = await _identityRepository.getActiveNonNegotiables();
    if (nonNegotiablesResult.isFailure) {
      return Result.failure(nonNegotiablesResult.failure);
    }

    final alterEgoResult = await _identityRepository.getAlterEgo();
    if (alterEgoResult.isFailure) {
      return Result.failure(alterEgoResult.failure);
    }

    final payload = <String, dynamic>{
      'exportedAt': DateTime.now().toIso8601String(),
      'schemaVersion': 1,
      'missions': missionsResult.data
          .map(
            (m) => {
              'title': m.title,
              'description': m.description,
              'status': m.status.name,
              'category': m.category,
              'createdAt': m.createdAt.toIso8601String(),
            },
          )
          .toList(),
      'courtCases': courtCasesResult.data
          .map(
            (c) => {
              'claim': c.claim,
              'verdict': c.verdict?.name,
              'confidence': c.confidence,
              'createdAt': c.createdAt.toIso8601String(),
            },
          )
          .toList(),
      'nonNegotiables': nonNegotiablesResult.data
          .map(
            (n) => {
              'title': n.title,
              'category': n.category,
              'active': n.active,
            },
          )
          .toList(),
      'alterEgo': alterEgoResult.data == null
          ? null
          : {
              'name': alterEgoResult.data!.name,
              'missionStatement': alterEgoResult.data!.missionStatement,
              'values': alterEgoResult.data!.values,
            },
    };

    try {
      final dir = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final file = File('${dir.path}/aegis_export_$timestamp.json');
      await file.writeAsString(const JsonEncoder.withIndent('  ').convert(payload));
      return Result.success(file.path);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to write export file: $e'));
    }
  }
}
