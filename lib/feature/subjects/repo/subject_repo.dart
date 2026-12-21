import 'package:dio/dio.dart';
import 'package:singularity/core/network/api_endpoints.dart';
import 'package:singularity/core/network/dio_client.dart';
import 'package:singularity/feature/subjects/model/Subject.dart';

class SubjectRepository {
  final dio = Dio_client();

  Future<List<Subject>> getSubjectRepo() async {
    try {
      final response = await dio.get(endpoint: Api_endpoint.SubjectCrud);
      if (response.statusCode == 200) {
        final List result = response.data;
        if (result.isEmpty) throw Exception("the subject list is empty");
        return result.map((subject) => Subject.fromJson(subject)).toList();
      }
      throw Exception("there is err in the backend");
    } on DioException {
      rethrow;
    }
  }
}
