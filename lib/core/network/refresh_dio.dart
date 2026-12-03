

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class RefreshDio{
  static final Dio dio = Dio(
      BaseOptions(
        baseUrl: dotenv.env["API_BASE_URL"]!,
        contentType: "application/json",
          receiveTimeout: const Duration(seconds: 15),
        connectTimeout: const Duration(seconds: 15)
      )
    );

}