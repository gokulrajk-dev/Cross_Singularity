import 'package:dio/dio.dart';
import 'package:singularity/all_models/TimetablePeriod.dart';
import 'package:singularity/core/network/api_endpoints.dart';
import 'package:singularity/core/network/dio_client.dart';

class TimetableGetRepo {
  final dio = Dio_client();

  Future<List<TimetablePeriod>> getTimeTableApi() async {
    try {
      final response = await dio.get(endpoint: Api_endpoint.TimeTableCrud);
      if (response.statusCode == 200) {
        final List result = response.data;
        if (result.isEmpty) {
          throw Exception('time table data is empty');
        }
        return result
            .map(
              (timetable) => TimetablePeriod.fromJson(timetable),
            )
            .toList();
      }
      throw Exception("there is err in the api call ${response.statusCode}");
    } on DioException {
      rethrow;
    }
  }
}
