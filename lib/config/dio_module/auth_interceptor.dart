import 'package:dio/dio.dart';
import 'package:examy_app/config/services/token_service.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthInterceptor extends Interceptor {
  final TokenService _tokenService;
  String? _accessToken;

  AuthInterceptor(this._tokenService);

  void setToken(String token) => _accessToken = token;
  void clearToken() => _accessToken = null;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = _accessToken ?? await _tokenService.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['token'] = token;
    }
    handler.next(options);
  }
}
