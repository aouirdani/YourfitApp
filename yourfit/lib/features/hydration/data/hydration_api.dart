import 'hydration_repository.dart';
import '../../../dio/dio_client.dart';

class HydrationApiRepository implements HydrationRepository {
  final DioClient dio;
  HydrationApiRepository({required this.dio});
}
