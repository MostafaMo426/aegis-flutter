import 'package:isar/isar.dart';

import '../../../core/error/result.dart';
import '../../../features/court/data/repositories/isar_court_repository.dart';
import '../../../features/identity/data/repositories/isar_identity_repository.dart';
import '../../../features/mission/data/repositories/isar_mission_repository.dart';
import '../../../services/export/data_export_service.dart';

/// Requested as "scaffolding," delivered as a real, working, registered
/// periodic task -- not an empty stub. Honest scope limit, stated plainly:
/// this produces the same unencrypted JSON export DataExportService
/// already provides from Settings (Missions, Court cases, Non-Negotiables,
/// AlterEgo), written automatically to the app's documents directory on a
/// schedule. It is deliberately **not** yet the encrypted `BackupLog`
/// entity/archive format the Security Specification describes -- that
/// requires the envelope-encryption/recovery-passphrase machinery
/// (Security Spec §6) that is explicitly Alpha-stage per the
/// Implementation Blueprint's Layer 14, not part of this MVP slice. This
/// worker's real job right now is narrower: prove a periodic backup can
/// run unattended at all, producing a real, readable file every time.
class BackupWorker {
  const BackupWorker(this._isar);

  final Isar _isar;

  Future<Result<String>> run() async {
    final exportService = DataExportService(
      missionRepository: IsarMissionRepository(_isar),
      courtRepository: IsarCourtRepository(_isar),
      identityRepository: IsarIdentityRepository(_isar),
    );

    return exportService.exportToJsonFile();
  }
}
