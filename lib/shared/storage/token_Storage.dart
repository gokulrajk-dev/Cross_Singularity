import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static final _storage = const FlutterSecureStorage();

  static Future<String?> get_accessToken() async {
    return await _storage.read(key: "access");
  }

  static Future<String?> get_refreshToken() async {
    return await _storage.read(key: "refresh");
  }

  static Future<void> set_access_refreshToken(
      String access, String refresh) async {
    await _storage.write(key: "access", value: access);
    await _storage.write(key: "refresh", value: refresh);
  }

  static Future<void> deleteAllToken() async {
    await _storage.deleteAll();
  }
}
