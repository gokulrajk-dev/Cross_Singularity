import 'package:dio/dio.dart';
import 'package:singularity/core/network/refresh_dio.dart';
import 'package:singularity/shared/storage/token_Storage.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;

  AuthInterceptor(this.dio);

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final access = await TokenStorage.get_accessToken();
    if (access != null) {
      options.headers["Authorization"] = "Bearer $access";
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final refresh = await TokenStorage.get_refreshToken();

      if (refresh == null) {
        await TokenStorage.deleteAllToken();
        return handler.next(err);
      }

      try {
        final response = await RefreshDio.dio.post("/Teacher/auth/token/refresh/",data: {
          "refresh" : refresh
        });

        final result = response.data;

        final newaccess = result["access"];
        final Newrefresh = result["access"];

        await TokenStorage.set_access_refreshToken(newaccess, Newrefresh);

        err.requestOptions.headers["Authorization"] = "Bearer $newaccess";

        final newrequest = await dio.fetch(err.requestOptions);
        return handler.resolve(newrequest);

      } catch (_) {
        await TokenStorage.deleteAllToken();
      }
      handler.next(err);
    }
  }
}
