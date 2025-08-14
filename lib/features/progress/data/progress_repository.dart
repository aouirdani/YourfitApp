import '../domain/models/body_metric.dart';

abstract class ProgressRepository {
	Future<List<BodyMetric>> query({required DateTime from, required DateTime to});
	Future<BodyMetric> add(BodyMetric metric);
}