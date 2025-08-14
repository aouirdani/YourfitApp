import 'nutrition_repository.dart';
import '../../../dio/dio_client.dart';

class NutritionApiRepository implements NutritionRepository {
  final DioClient dio;
  NutritionApiRepository({required this.dio});
}
