import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Dio_public  {
  late final Dio dio;
  final BaseUrl = dotenv.env["API_BASE_URL"];

  Dio_public() {
    dio = Dio(
      BaseOptions(
        baseUrl: "$BaseUrl",
        headers: {
          "Context_Type": "application/json",
          "Accept": "application/json"
        },
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );
    dio.interceptors
        .add(LogInterceptor(requestHeader: true, requestBody: true));
  }

  Future<Response> get(
      {required String endpoint, Map<String, dynamic>? queryParameter}) async {
    return await dio.get(endpoint, queryParameters: queryParameter);
  }

  Future<Response> post(
      {required String endpoint, required dynamic data}) async {
    return await dio.post(endpoint, data: data);
  }

  Future<Response> put(
      {required String endpoint, required dynamic data}) async {
    return await dio.put(endpoint, data: data);
  }

  Future<Response> delete({required String endpoint}) async {
    return await dio.delete(endpoint);
  }
}
