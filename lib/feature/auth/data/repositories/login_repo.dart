import 'package:singularity/core/network/api_endpoints.dart';
import 'package:singularity/core/network/dio_public.dart';

class login_repo {
  final dio = Dio_public();

  Future<Map<String, dynamic>> Login_rep(
      {required String email,
      required String password,
      required String role,
      int? classroom_id}) async {
    final response = await dio.post(
      endpoint: Api_endpoint.TeacherLogin,
      data: {
        "email": email,
        "password": password,
        "role": role,
        "classroom": classroom_id
      },
    );
    return response.data;
  }

  Future<void> logout_repo({required String refresh})async{
    await dio.post(endpoint: Api_endpoint.logout, data: {
      "refresh":refresh,
    });
  }


}
