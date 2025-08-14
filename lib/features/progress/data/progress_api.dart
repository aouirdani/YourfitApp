import 'package:dio/dio.dart';

import '../domain/models/body_metric.dart';
import 'progress_repository.dart';

class RestProgressRepository implements ProgressRepository {
	RestProgressRepository(this._dio);
	final Dio _dio;

	@override
	Future<List<BodyMetric>> query({required DateTime from, required DateTime to}) async {
		final resp = await _dio.get('/api/body-metrics', queryParameters: {
			'from': from.toIso8601String().split('T').first,
			'to': to.toIso8601String().split('T').first,
		});
		return (resp.data as List).map((e) => BodyMetric.fromJson(e as Map<String, dynamic>)).toList();
	}

	@override
	Future<BodyMetric> add(BodyMetric metric) async {
		final resp = await _dio.post('/api/body-metrics', data: metric.toJson());
		return BodyMetric.fromJson(resp.data as Map<String, dynamic>);
	}
}