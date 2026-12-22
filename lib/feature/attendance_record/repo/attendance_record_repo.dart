import 'package:dio/dio.dart';
import 'package:singularity/core/network/api_endpoints.dart';
import 'package:singularity/core/network/dio_client.dart';
import 'package:singularity/feature/attendance_record/data/StudentEnrollment.dart';

class AttendanceRecordRepo {
  final dio = Dio_client();

  Future<List<StudentEnrollment>> getAttendanceRecordRepo(String date) async {
    try {
      final response =
          await dio.get(endpoint: Api_endpoint.getStudentEnrollment(date));
      if (response.statusCode == 200) {
        final List result = response.data;
        if (result.isEmpty) throw Exception("the result is empty");
        return result
            .map((studentEnroll) => StudentEnrollment.fromJson(studentEnroll))
            .toList();
      }
      throw Exception("the error in the api ${response.statusCode}");
    } on DioException {
      rethrow;
    }
  }
}
