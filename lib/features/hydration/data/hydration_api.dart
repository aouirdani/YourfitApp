import 'package:dio/dio.dart';

import '../domain/models/hydration_intake.dart';
import 'hydration_repository.dart';

class RestHydrationRepository implements HydrationRepository {
	RestHydrationRepository(this._dio);
	final Dio _dio;

	@override
	Future<(int totalMl, List<HydrationIntake> items)> getToday() async {
		final resp = await _dio.get('/api/hydration/today');
		final data = resp.data as Map<String, dynamic>;
		final items = (data['items'] as List<dynamic>).map((e) => HydrationIntake.fromJson(e as Map<String, dynamic>)).toList();
		return ((data['total_ml'] as num).toInt(), items);
	}

	@override
	Future<HydrationIntake> addIntake({required int amountMl, DateTime? loggedAt}) async {
		final resp = await _dio.post('/api/hydration/intakes', data: {
			'amount_ml': amountMl,
			'logged_at': loggedAt?.toIso8601String(),
		});
		return HydrationIntake.fromJson(resp.data as Map<String, dynamic>);
	}

	@override
	Future<void> deleteIntake(int id) async {
		await _dio.delete('/api/hydration/intakes/' + id.toString());
	}
}