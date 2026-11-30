import 'package:examy_app/config/base_response/base_response.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@singleton
class TokenService {
  static const _tokenKey = 'auth_token';
  final FlutterSecureStorage _storage;

  TokenService(this._storage);

  Future<BaseResponse<bool>> saveToken(String token) async {
    try {
      await _storage.write(key: _tokenKey, value: token);
      return SuccessBaseResponse<bool>(data: true);
    } catch (e) {
      return ErrorBaseResponse<bool>(errorObj: e);
    }
  }

  Future<String?> getToken() => _storage.read(key: _tokenKey);

  Future<void> deleteToken() => _storage.delete(key: _tokenKey);
}

@module
abstract class StorageModule {
  @singleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();
}
