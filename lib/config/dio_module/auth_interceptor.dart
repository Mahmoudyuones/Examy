import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthInterceptor extends Interceptor {
  String? _accessToken =
      "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjZiMDJkN2UyMjQ4OGZlNjhjZTlkMWYxNyIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzk1ODc1NzkwfQ.F2ZG1E2ErNl1eItK3xg2wxbT07pkbIT6qv0hyyJUp9M";

  void setToken(String token) => _accessToken = token;

  void clearToken() => _accessToken = null;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _accessToken;
    if (token != null && token.isNotEmpty) {
      options.headers['token'] = token;
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.next(err);
  }
}
