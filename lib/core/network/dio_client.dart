import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:singularity/core/network/Auth_Intercepter.dart';

class Dio_client {
  late final Dio dio;
  final baseUrl = dotenv.env["API_BASE_URL"]!;

  Dio_client() {
    dio = Dio(
      BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          headers: {
            "Context_Type": "application/json",
            "Accept": "application/json"
          }),
    );
    dio.interceptors.add(AuthInterceptor(dio));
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
