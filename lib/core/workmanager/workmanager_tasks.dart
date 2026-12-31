/// Task name constants shared between registration (main isolate) and
/// dispatch (background isolate) -- a single source of truth so the two
/// can never silently drift apart on what string identifies which worker.
class WorkManagerTasks {
  WorkManagerTasks._();

  static const aggregation = 'aegis_aggregation_task';
  static const notification = 'aegis_notification_task';
  static const backup = 'aegis_backup_task';
  static const patternEngine = 'aegis_pattern_engine_task';
}
