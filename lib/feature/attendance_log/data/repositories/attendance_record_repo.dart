import 'package:dio/dio.dart';
import 'package:singularity/all_models/AttendanceRecord.dart';
import 'package:singularity/core/network/api_endpoints.dart';
import 'package:singularity/core/network/dio_client.dart';

class AttendanceLogRecordRepository {
  final dio = Dio_client();

  Future<List<AttendanceRecord>> getAttendanceRepositoryApi() async {
    try {
      final response =
          await dio.get(endpoint: Api_endpoint.AttendanceLogRecordCrud);
      if (response.statusCode == 200) {
        final List result = response.data;
        if (result.isEmpty) {
          throw Exception('College data is empty');
        }
        return result
            .map(
              (AttendancelogRecord) => AttendanceRecord.fromJson(AttendancelogRecord),
            )
            .toList();
      }
      throw Exception("there is err in the api call ${response.statusCode}");
    } on DioException {
      rethrow;
    }
  }
}
