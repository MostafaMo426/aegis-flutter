import 'package:isar/isar.dart';

import '../../domain/entities/awareness_entities.dart';

part 'app_session_model.g.dart';

@collection
class AppSessionModel {
  AppSessionModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late String packageName;

  late String appName;

  @Index()
  @enumerated
  late AppCategoryModel category;

  @Index()
  late DateTime startTime;
  DateTime? endTime;
}

enum AppCategoryModel { mission, neutral, recovery, drift }

class AppSessionMapper {
  AppSessionMapper._();

  static AppSession toEntity(AppSessionModel model) {
    return AppSession(
      id: model.uuid,
      packageName: model.packageName,
      appName: model.appName,
      category: AppCategory.values[model.category.index],
      startTime: model.startTime,
      endTime: model.endTime,
    );
  }

  static AppSessionModel toModel(AppSession entity, {int? existingIsarId}) {
    final model = AppSessionModel()
      ..uuid = entity.id
      ..packageName = entity.packageName
      ..appName = entity.appName
      ..category = AppCategoryModel.values[entity.category.index]
      ..startTime = entity.startTime
      ..endTime = entity.endTime;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
