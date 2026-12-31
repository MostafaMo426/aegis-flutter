import 'package:isar/isar.dart';

import '../../domain/entities/court_entities.dart';

part 'court_case_model.g.dart';

@collection
class CourtCaseModel {
  CourtCaseModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  late String claim;

  @Index()
  @enumerated
  CourtVerdictModel verdict = CourtVerdictModel.none;

  double? confidence;
  late DateTime createdAt;
  DateTime? resolvedAt;

  @enumerated
  CourtGenerationTierModel generationTier = CourtGenerationTierModel.none;

  String? analysis;
}

@collection
class CourtEvidenceModel {
  CourtEvidenceModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late String caseUuid;

  @enumerated
  late EvidenceSideModel side;

  late String description;
}

enum CourtVerdictModel { none, proven, notProven, inconclusive, notSupported }

enum EvidenceSideModel { forClaim, againstClaim }

enum CourtGenerationTierModel { none, gemini, deterministic }

class CourtCaseMapper {
  CourtCaseMapper._();

  static CourtCase toEntity(CourtCaseModel model) {
    return CourtCase(
      id: model.uuid,
      claim: model.claim,
      verdict: model.verdict == CourtVerdictModel.none
          ? null
          : CourtVerdict.values[model.verdict.index - 1],
      confidence: model.confidence,
      createdAt: model.createdAt,
      resolvedAt: model.resolvedAt,
      generationTier: model.generationTier == CourtGenerationTierModel.none
          ? null
          : CourtGenerationTier.values[model.generationTier.index - 1],
      analysis: model.analysis,
    );
  }

  static CourtCaseModel toModel(CourtCase entity, {int? existingIsarId}) {
    final model = CourtCaseModel()
      ..uuid = entity.id
      ..claim = entity.claim
      ..verdict = entity.verdict == null
          ? CourtVerdictModel.none
          : CourtVerdictModel.values[entity.verdict!.index + 1]
      ..confidence = entity.confidence
      ..createdAt = entity.createdAt
      ..resolvedAt = entity.resolvedAt
      ..generationTier = entity.generationTier == null
          ? CourtGenerationTierModel.none
          : CourtGenerationTierModel.values[entity.generationTier!.index + 1]
      ..analysis = entity.analysis;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}

class CourtEvidenceMapper {
  CourtEvidenceMapper._();

  static CourtEvidence toEntity(CourtEvidenceModel model) {
    return CourtEvidence(
      id: model.uuid,
      caseId: model.caseUuid,
      side: EvidenceSide.values[model.side.index],
      description: model.description,
    );
  }

  static CourtEvidenceModel toModel(CourtEvidence entity, {int? existingIsarId}) {
    final model = CourtEvidenceModel()
      ..uuid = entity.id
      ..caseUuid = entity.caseId
      ..side = EvidenceSideModel.values[entity.side.index]
      ..description = entity.description;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
