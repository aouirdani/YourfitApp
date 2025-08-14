import 'workouts_repository.dart';
import '../../../dio/dio_client.dart';

class WorkoutsApiRepository implements WorkoutsRepository {
  final DioClient dio;
  WorkoutsApiRepository({required this.dio});
}
