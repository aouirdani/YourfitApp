import '../domain/models/hydration_intake.dart';

abstract class HydrationRepository {
	Future<(int totalMl, List<HydrationIntake> items)> getToday();
	Future<HydrationIntake> addIntake({required int amountMl, DateTime? loggedAt});
	Future<void> deleteIntake(int id);
}