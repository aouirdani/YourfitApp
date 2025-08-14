import 'progress_repository.dart';
import '../../../dio/dio_client.dart';

class ProgressApiRepository implements ProgressRepository {
  final DioClient dio;
  ProgressApiRepository({required this.dio});
}
