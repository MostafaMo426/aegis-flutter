import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/isar_provider.dart';
import '../../../../services/scoring/analytics_service.dart';
import '../../../awareness/presentation/providers/awareness_providers.dart';
import '../../data/repositories/isar_analytics_repository.dart';
import '../../domain/entities/aggregate_bucket.dart';
import '../../domain/repositories/analytics_repository.dart';

final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return IsarAnalyticsRepository(ref.watch(isarProvider));
});

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return AnalyticsService(
    awarenessRepository: ref.watch(awarenessRepositoryProvider),
    analyticsRepository: ref.watch(analyticsRepositoryProvider),
  );
});

final todayAggregateBucketProvider = FutureProvider<AggregateBucket>((ref) async {
  final result = await ref.read(analyticsServiceProvider).computeTodayLive();
  return result.when(success: (bucket) => bucket, failure: (f) => throw f);
});

final weeklyBucketsProvider = FutureProvider<List<AggregateBucket>>((ref) async {
  final since = DateTime.now().subtract(const Duration(days: 7));
  final result = await ref.read(analyticsRepositoryProvider).getBucketsSince(since);
  return result.when(success: (buckets) => buckets, failure: (f) => throw f);
});
