import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import '../../bootstrap/database_bootstrap.dart';

/// The single Isar instance, resolved once during bootstrap and exposed
/// here so every repository provider depends on this one provider rather
/// than reaching into DatabaseBootstrap directly -- keeps the DI graph
/// (Clean Architecture Spec §10) the single source of truth for wiring.
final isarProvider = Provider<Isar>((ref) {
  return DatabaseBootstrap.isar;
});
