import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'domain_event_bus.dart';

/// The single, app-wide instance. `ref.onDispose` closes the underlying
/// StreamController if the provider itself is ever torn down (it won't be,
/// in normal app operation, since nothing invalidates a global core
/// provider -- but a leaked stream on hot-restart during development is a
/// real, avoidable annoyance, so the disposal hook is real, not decorative).
final domainEventBusProvider = Provider<DomainEventBus>((ref) {
  final bus = DomainEventBus();
  ref.onDispose(bus.dispose);
  return bus;
});
